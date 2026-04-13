function main()
    M = 3;            % Number of constellation points
    epsilon = .001;    % Example epsilon value
    
    % Optimize the constellation points
    [optimal_positions, optimal_P] = optimize_positions(M, epsilon);
    save('Results.mat','optimal_P','optimal_positions');
    
    % Plot the constellation points and their Voronoi regions
    plot_constellation(optimal_positions);
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function in_region = check_voronoi_region(z, q, constellation_points)
    % Calculate the distance from each point in z to all constellation points
    
    distances = abs(bsxfun(@minus, z, reshape(constellation_points, 1, 1, [])));

% Find the index of the minimum distance for each entry in Z
[~, indices] = min(distances, [], 3);
    

    % If the closest point is q, then z is inside the Voronoi region of q
    in_region = (indices == q);  % Return 1 if inside, 0 if outside
end
%%%%%%%%%%%%%%%%%%%%%%%%
function [c, ceq] = constraints(constellation_points_flat, M, epsilon)
    % Reshape the flattened array into real and imaginary parts
    real_parts = constellation_points_flat(1:M);    % First M elements for real parts
    imag_parts = constellation_points_flat(M+1:end); % Last M elements for imaginary parts
    
    % Reconstruct the complex constellation points
    constellation_points = real_parts + 1i * imag_parts;  % M x 1 complex array
    
    % Compute the transition probabilities matrix
    p = transition_probabilities(constellation_points, M);
    
    % Inequality constraints
    c = [];  % No other inequality constraints, just the transition probability constraints

    % Add the two constraints for each pair (r, q)
    for r = 1:M-1
        for q = 1:M
            % p(r+1, q) - e^epsilon * p(r, q) <= 0
            c = [c; p(r+1, q) - exp(epsilon) * p(r, q)];
            
            % e^(-epsilon) * p(r, q) - p(r+1, q) <= 0
            c = [c; exp(-epsilon) * p(r, q) - p(r+1, q)];
        end
    end
    
    % No equality constraints
    ceq = [];
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Step 1: Initial Setup of Constellation Points
function constellation_points_init = initialize_constellation(M)
    % Initialize constellation points on a circle (equidistant points)
    theta = linspace(0, 2*pi, M + 1);  % M + 1 because linspace includes both endpoints
    constellation_points_init = (exp(1i * theta(1:M)))';  % Points on the unit circle
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Step 4: Objective Function
function objective = objective_function(constellation_points_flat, M)
    % Reshape the flattened array into real and imaginary parts
    real_parts = constellation_points_flat(1:M);    % First M elements for real parts
    imag_parts = constellation_points_flat(M+1:end); % Last M elements for imaginary parts
    
    % Reconstruct the complex constellation points
    constellation_points = real_parts + 1i * imag_parts;  % M x 1 complex array
    
    % Compute the transition probabilities matrix
    p = transition_probabilities(constellation_points, M);
    
    % Maximize the minimum correct probability (maximize min(p(r, r)))
    objective = -min(diag(p));  % Negate because fmincon minimizes
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [optimal_positions, optimal_P] = optimize_positions(M, epsilon)
    % Initialize constellation points
    init_pos = initialize_constellation(M);
    
    % Flatten the initial positions to a single vector (2M x 1)
    init_pos_flat = [real(init_pos); imag(init_pos)];
    
    % Define optimization options
    options = optimoptions('fmincon', 'Display', 'iter', 'Algorithm', 'interior-point');
    
    % Run the optimization
    [optimal_positions_flat, fval] = fmincon(@(x) objective_function(x, M), ...
                                              init_pos_flat, [], [], [], [], ...
                                              [], [], @(x) constraints(x, M, epsilon), options);
    
    % Reshape the flattened optimal positions back into complex values
    real_parts = optimal_positions_flat(1:M);    % First M elements for real parts
    imag_parts = optimal_positions_flat(M+1:end); % Last M elements for imaginary parts
    optimal_positions = real_parts + 1i * imag_parts;  % M x 1 complex array
    
    % Compute the optimal probability transition matrix
    optimal_P = transition_probabilities(optimal_positions, M);
    
    % Display the results
    disp('Optimal constellation positions:');
    disp(optimal_positions);
    disp('Optimal probability transition matrix:');
    disp(optimal_P);
end
%%%%%%%%%%%%%%%%%%%%%%%
function plot_constellation(optimal_positions)
    % Plot constellation points and Voronoi regions
    figure;
    hold on;
    voronoi(real(optimal_positions), imag(optimal_positions));
    
    % Plot constellation points with labels
    for i = 1:length(optimal_positions)
        text(real(optimal_positions(i)), imag(optimal_positions(i)), num2str(i), ...
             'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 12);
        plot(real(optimal_positions(i)), imag(optimal_positions(i)), 'ro', 'MarkerFaceColor', 'r');
    end
    
    title('Optimal Constellation Points and Voronoi Regions');
    axis equal;
    hold off;
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function p = transition_probabilities(constellation_points, M)
    % Initialize the probability matrix
    p = zeros(M, M);  
    
    % Set integration bounds for x and y
    x_min = min(real(constellation_points)) - 5;
    x_max = max(real(constellation_points)) + 5;
    y_min = min(imag(constellation_points)) - 5;
    y_max = max(imag(constellation_points)) + 5;
    
    % Loop over all pairs of (r, q)
    for r = 1:M
        for q = 1:M
            % Gaussian pdf for received signal (element-wise)
            pdf = @(z, r) exp(-abs(z - constellation_points(r)).^2 / 2) / (2*pi);
            
            % Define the Voronoi region for point q (element-wise)
            voronoi_region = @(x, y) check_voronoi_region(x + 1i*y, q, constellation_points);
            
            % Perform the integration over the Voronoi region of point q
            p(r, q) = integral2(@(x, y) pdf(x + 1i*y, r) .* voronoi_region(x, y), ...
                                x_min, x_max, y_min, y_max);
        end
    end
   %p = p./sum(p,2); 
end

