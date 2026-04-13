function [optimal_positions, optimal_P] = optimize_positions(M, epsilon, RR)
    % Initialize constellation points
    init_pos = initialize_constellation(M);
    
    % Flatten the initial positions to a single vector (2M x 1)
    init_pos_flat = [real(init_pos); imag(init_pos)];
    
    % Define the bounds for the optimization (keep within the disk)
    lb = -RR * ones(2 * M, 1);  % Lower bound
    ub = RR * ones(2 * M, 1);   % Upper bound
    
    % Define optimization options (simulated annealing)
    options = optimoptions('simulannealbnd', 'Display', 'iter', 'PlotFcn', {@optimplotfval}, 'InitialTemperature', 100, 'TemperatureFcn', @custom_temperature);
    
    % Run the simulated annealing optimization
    [optimal_positions_flat, fval] = simulannealbnd(@(x) objective_function_with_penalty(x, M, epsilon), ...
                                                    init_pos_flat, lb, ub, options);
    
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

% Define a custom temperature decay function
function newT = custom_temperature(T)
    % Example: Geometric decay by a factor of 0.95
    newT = 0.95 * T;
end