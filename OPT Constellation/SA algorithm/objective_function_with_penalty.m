function objective = objective_function_with_penalty(constellation_points_flat, M, epsilon)
    % Reshape the flattened array into real and imaginary parts
    real_parts = constellation_points_flat(1:M);    % First M elements for real parts
    imag_parts = constellation_points_flat(M+1:end); % Last M elements for imaginary parts
    
    % Reconstruct the complex constellation points
    constellation_points = real_parts + 1i * imag_parts;  % M x 1 complex array
    
    % Compute the transition probabilities matrix
    p = transition_probabilities(constellation_points, M);
    
    % Maximize the minimum correct probability (maximize min(p(r, r)))
    objective = -min(diag(p));  % Negate because simulannealbnd minimizes
    
    % Add the penalty for violating constraints
    penalty = 0;
    %M = length(constellation_points);
% Transition probability constraints penalties
penalty = penalty + sum(sum(max(0, p(2:end, :) - exp(epsilon) * p(1:end-1, :)))); % First condition
penalty = penalty + sum(sum(max(0, exp(-epsilon) * p(1:end-1, :) - p(2:end, :)))); % Second condition
    
    % Total objective with penalty
    objective = objective + penalty;
end