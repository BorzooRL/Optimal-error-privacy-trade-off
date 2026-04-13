function in_region = check_voronoi_region(z, q, constellation_points)
    % Calculate the distance from each point in z to all constellation points
    
    distances = abs(bsxfun(@minus, z, reshape(constellation_points, 1, 1, [])));

% Find the index of the minimum distance for each entry in Z
[~, indices] = min(distances, [], 3);
    

    % If the closest point is q, then z is inside the Voronoi region of q
    in_region = (indices == q);  % Return 1 if inside, 0 if outside
end
