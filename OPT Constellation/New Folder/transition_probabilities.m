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
