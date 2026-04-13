% Step 1: Initial Setup of Constellation Points
function constellation_points_init = initialize_constellation(M)
    % Initialize constellation points on a circle (equidistant points)
    theta = linspace(0, 2*pi, M + 1);  % M + 1 because linspace includes both endpoints
    constellation_points_init = (exp(1i * theta(1:M)))';  % Points on the unit circle
end
