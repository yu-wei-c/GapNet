function plot_segmented_area(X, Y, points_cells, sensor_name, color, output_folder)
   
    % Plot the points
    figure;
    plot(points_cells{1}(1), points_cells{1}(2), 'ro'); hold on;
    for i = 2:numel(points_cells)
        plot(points_cells{i}(1), points_cells{i}(2), 'ro');
    end
    
    % get mask of the polygon
    mask = get_mask_of_polygon(X, Y, points_cells);

    % Display the segmented area
    %imshow(mask);
    
    surf(X, Y, mask, 'EdgeColor', 'none');
    axis square;
    view(2)
    colormap([0, 0, 0; color]); % Black and red colormap
    title(['Segmented Area ' sensor_name]);

    exportgraphics(gcf, ['Segmented Area ' sensor_name '.jpg'], 'Resolution', 600);
    save([output_folder filesep 'Segmented Area ' sensor_name '.mat'])
end
