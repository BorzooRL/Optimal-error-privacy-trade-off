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
