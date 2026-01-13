function plot_avg_data_distro_only_origin(mask, mean_X_cluster_origin, y_label, model_name, cluster_num, cluster_cood, celltypes, cellcolor, cellNum, outputfolder)
figure; hold on; 
x = 0:10:200;

mask = ~mask;
for i = 1:size(mask, 1)
    mask_cell = mask(i, :);
    if any(mask_cell) > 0
        plot(x, zeros(size(mean_X_cluster_origin(i, :))), '*', 'color', cellcolor{i}, 'LineWidth', 2);
        % % if isnumeric(cellcolor{i})
        % %     plot(x, (mean_X_cluster(i, :)), '-*', 'color', cellcolor{i});
        % % else
        % %     plot(x, (mean_X_cluster(i, :)), '-*', cellcolor{i});
        % % end
    elseif sum(mask_cell) == 0
        plot(x, (mean_X_cluster_origin(i, :)), 'color', cellcolor{i}, 'LineWidth', 2);
        % % % if isnumeric(cellcolor{i})
        % % %     plot(x, (mean_X_cluster(i, :)), 'color', cellcolor{i}, 'LineWidth', 2);
        % % % else
        % % %     plot(x, (mean_X_cluster(i, :)), cellcolor{i}, 'LineWidth', 2);
        % % % end
    end
end

%set(gca, 'YScale', 'log')
xticks(0:40:200);
yticks(0:0.5:2);
ylim([0 1.5])

% Customize the plot
box on;
xlabel('Radius (\mum)', 'FontSize', 15); % Include the unit "μm" in the label
ylabel(y_label, 'FontSize', 15);

% Set axis limits to have an equal aspect ratio
axis square;

% Add grid
grid off;

% Title and legend
title(['cluster starting point: [' num2str(cluster_cood(1)) ', ' num2str(cluster_cood(2)) ']'],'FontSize', 15);
%legend(celltypes{1}, celltypes{2}, celltypes{3}, celltypes{4}, celltypes{5}, 'Location', 'northwest','FontSize', 12);
legend(celltypes, 'Location', 'northwest','FontSize', 12);
legend('boxoff')

hold off
exportgraphics(gca, [outputfolder filesep 'avg_data_distro_' cluster_num '_' model_name '.jpg'],'Resolution',600);
save([outputfolder filesep 'avg_data_distro_' cluster_num '_' model_name '.mat'], 'mean_X_cluster_origin')

end