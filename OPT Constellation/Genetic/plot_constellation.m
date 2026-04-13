function plot_constellation(optimal_positions)
    % Plot constellation points and Voronoi regions
    figure;
    hold on;
    voronoi(real(optimal_positions), imag(optimal_positions));
    
    % Plot constellation points with labels
    for i = 1:length(optimal_positions)
        text(real(optimal_positions(i)), imag(optimal_positions(i)), num2str(i), ...
             'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', 'FontSize', 12);
        plot(real(optimal_positions(i)), imag(optimal_positions(i)), 'ro', 'MarkerFaceColor', 'r');
    end
    
    title('Optimal Constellation Points and Voronoi Regions');
    axis equal;
    hold off;
end
