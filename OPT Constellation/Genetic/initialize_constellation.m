% Step 1: Initial Setup of Constellation Points
function constellation_points_init = initialize_constellation(M)
    % Initialize constellation points on a circle (equidistant points)
    %theta = linspace(0, 2*pi, M + 1);  % M + 1 because linspace includes both endpoints
    %constellation_points_init = .1*(exp(1i * theta(1:M)))';  % Points on circle
    constellation_points_init = randn(M,1)+1i*randn(M,1);
end
