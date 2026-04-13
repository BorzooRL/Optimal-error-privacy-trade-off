function main()
    M = 5;            % Number of constellation points
    epsilon = 1;  % Example epsilon value
    RR = 10;          % Radius of the disk

    % Optimize the constellation points using simulated annealing
    [optimal_positions, optimal_P] = optimize_positions(M, epsilon, RR);
    %save('Results.mat', 'optimal_P', 'optimal_positions');
    
    % Plot the constellation points and their Voronoi regions
    plot_constellation(optimal_positions);
end


