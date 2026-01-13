function mask = get_mask_of_polygon(X, Y, points_cells)
    
    mask = zeros(size(X));
    
    % Create a polygon using the points
    polygon = cat(1, points_cells{:});
    
    % Check which points are inside the polygon
    inPolygon = inpolygon(X, Y, polygon(:, 1), polygon(:, 2));
    
    % Assign color based on the points inside or outside the polygon
    mask(inPolygon) = 1;  % Points inside the polygon (red)
    mask(~inPolygon) = 0; % Points outside the polygon (black)
end