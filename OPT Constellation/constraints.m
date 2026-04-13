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
