function plot_avg_data_distro(mask, mean_X_cluster_origin, mean_X_cluster_imputed, mean_X_cluster_generated, y_label, model_name, cluster_num, titleTXT, celltypes, cellcolor, cellNum, outputfolder, plot_reconstructed, plot_origin)
figure; hold on; 
x = 0:10:200;
% % % scatter(x, (mean_X_cluster_generated(1, :)), ['x' cellcolor{1}], 'LineWidth', 2, 'MarkerEdgeAlpha', 0.2);
% % % scatter(x, (mean_X_cluster_generated(2, :)), ['+' cellcolor{2}], 'LineWidth', 2, 'MarkerEdgeAlpha', 0.2);
% % % scatter(x, (mean_X_cluster_generated(3, :)), ['<' cellcolor{3}], 'LineWidth', 2, 'MarkerEdgeAlpha', 0.2);
% % % scatter(x, (mean_X_cluster_generated(4, :)), ['>' cellcolor{4}], 'LineWidth', 2, 'MarkerEdgeAlpha', 0.2);
% % % scatter(x, (mean_X_cluster_generated(5, :)), ['*' cellcolor{5}], 'LineWidth', 2, 'MarkerEdgeAlpha', 0.2);
% % % 
if plot_reconstructed
for i = 1:length(celltypes)
    if isnumeric(cellcolor{i})
        plot(x, (mean_X_cluster_generated(i, :)), 'color', cellcolor{i}, 'LineWidth', 2, 'LineStyle', '--');
    else
        plot(x, (mean_X_cluster_generated(i, :)), cellcolor{i}, 'LineWidth', 2, 'LineStyle', '--');
    end
end
end
% % % 
% % % plot(x, (mean_X_cluster_generated(1, :)), cellcolor{1}, 'LineWidth', 2, 'LineStyle', '--');
% % % plot(x, (mean_X_cluster_generated(2, :)), cellcolor{2}, 'LineWidth', 2, 'LineStyle', '--');
% % % plot(x, (mean_X_cluster_generated(3, :)), cellcolor{3}, 'LineWidth', 2, 'LineStyle', '--');
% % % plot(x, (mean_X_cluster_generated(4, :)), cellcolor{4}, 'LineWidth', 2, 'LineStyle', '--');
% % % if isnumeric(cellcolor{5})
% % %     plot(x, (mean_X_cluster_generated(5, :)), 'color', cellcolor{5}, 'LineWidth', 2, 'LineStyle', '--');
% % % else
% % %     plot(x, (mean_X_cluster_generated(5, :)), cellcolor{5}, 'LineWidth', 2, 'LineStyle', '--');
% % % end

mask = ~mask;
for i = 1:size(mask, 1)
    mask_cell = mask(i, :);
    if any(mask_cell) > 0 & plot_origin
        plot(x, (mean_X_cluster_imputed(i, :)), 'x', 'color', cellcolor{i}, 'MarkerSize', 8, 'LineWidth', 2);
        plot(x, (mean_X_cluster_origin(i, :)), '-', 'color', cellcolor{i}, 'MarkerSize', 8, 'LineWidth', 2);
        % % if isnumeric(cellcolor{i})
        % %     plot(x, (mean_X_cluster(i, :)), '-*', 'color', cellcolor{i});
        % % else
        % %     plot(x, (mean_X_cluster(i, :)), '-*', cellcolor{i});
        % % end
    elseif sum(mask_cell) == 0 & plot_origin
        plot(x, (mean_X_cluster_imputed(i, :)), 'color', cellcolor{i}, 'LineWidth', 2);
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
%title(['cluster starting point: [' num2str(cluster_cood(1)) ', ' num2str(cluster_cood(2)) ']'], 'FontSize', 15);
title(titleTXT, 'FontSize', 15);
%legend(celltypes{1}, celltypes{2}, celltypes{3}, celltypes{4}, celltypes{5}, 'Location', 'northwest','FontSize', 12);
legend(celltypes, 'Location', 'northwest','FontSize', 12);
legend('boxoff')

hold off
exportgraphics(gca, [outputfolder filesep 'avg_data_distro_' cluster_num '_' model_name '_origin_' num2str(plot_origin) '_reconstru_' num2str(plot_reconstructed) '.jpg'],'Resolution',600);
save([outputfolder filesep 'avg_data_distro_' cluster_num '_' model_name '_origin_' num2str(plot_origin) '_reconstru_' num2str(plot_reconstructed) '.mat'], 'mean_X_cluster_origin', 'mean_X_cluster_imputed', 'mean_X_cluster_generated')

end