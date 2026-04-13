function main()
    M = 3;            % Number of constellation points
    epsilon = .17;    % Example epsilon value
    
    % Optimize the constellation points
    [optimal_positions, optimal_P] = optimize_positions(M, epsilon);
    
    % Plot the constellation points and their Voronoi regions
    plot_constellation(optimal_positions);
end
