function [optimal_positions, optimal_P] = optimize_positions(M, epsilon)
    % Initialize constellation points
    init_pos = initialize_constellation(M);
    
    % Flatten the initial positions to a single vector (2M x 1)
    init_pos_flat = [real(init_pos); imag(init_pos)];
    
    % Define optimization options
    %options = optimoptions('fmincon', 'Display', 'iter', 'Algorithm', 'interior-point');
    options = optimoptions('ga',...
        'PopulationSize', 5, ... % Population size
    'MaxGenerations', 20, ... % Number of generations
    'MaxStallGenerations', 2, ... % Stall generations
    'PlotFcn', @gaplotbestf, ... % Plot the best fitness at each generation
    'Display', 'iter');
    % Run the optimization
    [optimal_positions_flat, fval] = ga(@(x) objective_function(x, M), 2*M,[],[],[],[],-5*ones(2*M,1),5*ones(2*M,1),@(x)constraints(x, M, epsilon),options);
    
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
