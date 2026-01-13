% Function to check if a point is in the polygon
function is_inside = is_point_in_polygon(point, X, Y, mask)
    % Find the grid cell closest to the point
    [~, x_idx] = min(abs(X(1, :) - point(1)));
    [~, y_idx] = min(abs(Y(:, 1) - point(2)));
    
    % Check if the point is inside the polygon mask
    is_inside = mask(y_idx, x_idx);
end