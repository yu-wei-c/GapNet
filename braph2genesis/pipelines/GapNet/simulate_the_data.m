%% Simulate the data

%% simulate_and_plot_grouped_trajectories_enhanced.m
% Simulate 5 longitudinal scores with 5 decay‐pattern groups,
% then plot a 5×5 panel highlighting each group in distinct colors

clearvars; close all;

%% Parameters
nSubjects   = 400;    % total subjects
nTimepoints = 30;     % number of visits
nScores     = 5;      % number of different scores
groups      = 1:5;    % group labels
grpSize     = floor(nSubjects/numel(groups));
time        = (1:nTimepoints)';
folderPath = 'Simulated_Cog'
mkdir(folderPath)

%% Colormap for groups
groupColors = lines(numel(groups));  % distinct RGB for each group

%% Assign each subject to a group (equal‐sized)
subjGroup = repelem(groups, grpSize);
if numel(subjGroup)<nSubjects
    subjGroup = [subjGroup, repmat(groups(end),1,nSubjects-numel(subjGroup))];
end
subjGroup = subjGroup(randperm(nSubjects));  % shuffle subjects

%% Simulate data with more pronounced decay and lower noise
data = nan(nSubjects, nTimepoints, nScores);
for s = 1:nSubjects
    g = subjGroup(s);
    for j = 1:nScores
        % Set decay rate tau based on group & score
        switch g
            case 1
                tau = 200;                     % almost no decay
            case 2
                tau = ismember(j,1:2)*5 + (~ismember(j,1:2))*200;
            case 3
                tau = ismember(j,3:4)*5 + (~ismember(j,3:4))*200;
            case 4
                tau = (j==5)*5 + (j~=5)*200;
            case 5
                tau = 5;                       % rapid decay on all
        end
        % random intercept + smooth noise
        intercept = randn*0.3;
        noise     = 0.05*randn(nTimepoints,1);
        data(s,:,j) = intercept + exp(-time/tau) + noise;
    end
end

%% Plot 5×5 panel with colored groups and stronger opacity
figure('Units','normalized','Position',[.05 .05 .9 .85]);
tiledlayout(5,5,'Padding','compact','TileSpacing','compact');
for g = groups
    for j = 1:nScores
        ax = nexttile((g-1)*nScores + j);
        hold(ax,'on');
        % All trajectories in light gray
        for s = 1:nSubjects
            y = data(s,:,j);
            valid = ~isnan(y);
            plot(time(valid), y(valid), 'Color',[0.7 0.7 0.7 0.25]);
        end
        % Highlight group g in its color
        idx = find(subjGroup==g);
        for s = idx
            y = data(s,:,j);
            valid = ~isnan(y);
            plot(time(valid), y(valid), 'Color',[groupColors(g,:) 0.8], 'LineWidth',1.2);
        end
        % Labels
        if g==1, title(sprintf('Score %d', j)); end
        if j==1, ylabel(sprintf('Group %d', g)); end
        if g==5, xlabel('Timepoint'); end
        xlim([1 nTimepoints]);
        set(ax,'FontSize',8);
        hold(ax,'off');
        axis tight square;
    end
end
sgtitle('Longitudinal Trajectories by Group & Score','FontSize',14);
% Save figure
dimFig = gcf;
saveas(dimFig,'grouped_trajectories_panel_enhanced.png');

%% Simulate tail‐biased missingness (~60% overall) per score
% Probability per timepoint increases linearly to 0.9 at end
pTail = linspace(0.1, 0.9, nTimepoints);
% Normalize to target ~60% missing
pTail = pTail * (0.6 / mean(pTail));
pTail(pTail>1) = 1;

% Preallocate 3D mask: subjects × timepoints × scores
maskAll = false(nSubjects, nTimepoints, nScores);

% Generate one mask per score
for j = 1:nScores
    for t = 1:nTimepoints
        mask = rand(nSubjects,1) < pTail(t);
        maskAll(:,t,j) = mask;
    end
    pctMissing(j) = mean(mask(:)) * 100;
    % Apply mask to that score
    temp = data(:,:,j);
    temp(maskAll(:,:,j)) = NaN;
    data_with_missingness(:,:,j) = temp;
end


%% Plot missingness (seperately)
% Export each value‐map separately as a square, tight figure
for i = 1:nScores
    mask = maskAll(:,:,i);              % missingness mask
    fname = ['cog score ' num2str(i)];
    [~, base, ~] = fileparts(fname);
    
    % Create square figure
    fig = figure('Name', base, 'NumberTitle','off',...
                 'Units','inches','Position',[1 1 4 4],...  % 4×4 inches
                 'PaperPositionMode','auto');

    % Plot binary map: white = missing, grey = observed
    imagesc(~mask);
    colormap([1 1 1; 0.7 0.7 0.7]);  % white for 0, light grey for 1
    set(gca,'Color','w');
    
    % Make axes tight and square
    axis tight square;
    
    % Add a small colorbar
    cb = colorbar('Ticks',[0,1],'TickLabels',{'Missing','Observed'});
    cb.Box = 'off';
    
    % Title with percentage missing
    title(sprintf('%s — %.1f%% missing', base, pctMissing(i)), ...
          'Interpreter','none','FontSize',10);
    
    % Save PNG with descriptive name
    outname = fullfile(folderPath, sprintf('%s_missing_map.png', base));
    saveas(fig, outname);
    close(fig);
end

%% Plot 1D trajectories with transparency + polynomial trend
for i = 1:nScores
    % Extract and prepare data
    C = data_with_missingness(:,:,i);                     % subjects × timepoints
    [nSubjects, nTimepoints] = size(C);
    t = 1:nTimepoints;
    fname = ['cog score ' num2str(i)];
    [~, base, ~] = fileparts(fname);

    % Create square figure
    fig = figure('Name', base, 'NumberTitle', 'off', ...
        'Units', 'inches', 'Position', [1 1 4 4], ...
        'PaperPositionMode', 'auto');
    hold on;

    % Plot all subject trajectories with transparency
    for s = 1:nSubjects
        y = C(s, :);
        valid = ~isnan(y);
        plot(t(valid), y(valid), 'Color', [0 0 0 0.1], 'LineWidth', 0.5);
    end

    % Format plot
    axis tight square;
    xlabel('Timepoint');
    ylabel('Score');
    title(strrep(base, '_', '\_'), 'Interpreter', 'tex', 'FontSize', 10);

    % Save and close
    outname = fullfile(folderPath, sprintf('%s_trajectory.png', base));
    saveas(fig, outname);
    close(fig);
end

%% Plot value heatmaps in same grid & format as missingness (separately)
% First compute global CLim across all datasets
allMins   = nanmin(data_with_missingness);
allMaxs   = nanmax(data_with_missingness);
globalMin = min(allMins, [], 'all');
globalMax = max(allMaxs, [], 'all');

% Export each values heatmap separately with consistent colorbar limits
for i = 1:nScores
    C    = data_with_missingness(:,:,i);               % data matrix (subjects × timepoints)
    mask = isnan(C);                  % missingness mask
    fname = ['cog score ' num2str(i)];
    [~, base, ~] = fileparts(fname);

    % Create square figure
    fig = figure('Name', base, 'NumberTitle','off', ...
                 'Units','inches','Position',[1 1 4 4], ...
                 'PaperPositionMode','auto');

    % Plot values (transparent where NaN) over black background
    imagesc(C, 'AlphaData', ~mask);
    colormap(parula);
    set(gca, 'Color', 'k');

    % Apply the same color limits to every figure
    caxis([globalMin globalMax]);

    % Make axes tight, square and remove ticks
    axis tight square;

    % Add colorbar
    cb = colorbar('Location','eastoutside');
    ylabel(cb, 'Score');

    % Title with percent missing
    title(sprintf('%s — %.1f%% missing', base, pctMissing(i)), ...
          'Interpreter','none','FontSize',10);

    % Save PNG
    outname = fullfile(folderPath, sprintf('%s_value_map.png', base));
    saveas(fig, outname);
    close(fig);
end

%% Plot 5×5 panel with missingness‐aware trajectories
figure('Units','normalized','Position',[.05 .05 .9 .85]);
tiledlayout(5,5,'Padding','compact','TileSpacing','compact');

for g = groups
    for j = 1:nScores
        ax = nexttile((g-1)*nScores + j);
        hold(ax,'on');
        
        % All trajectories in light gray, broken at NaNs
        for s = 1:nSubjects
            y = data_with_missingness(s,:,j);
            t = time;
            valid = ~isnan(y);
            
            % find contiguous runs of valid points
            d = diff([0 valid 0]);
            runStarts = find(d==1);
            runEnds   = find(d==-1)-1;
            
            for r = 1:numel(runStarts)
                ts = runStarts(r):runEnds(r);
                plot(ax, t(ts), y(ts), 'Color',[0.7 0.7 0.7 0.25]);
            end
        end
        
        % Highlight group g in its color, broken at NaNs
        idx = find(subjGroup==g);
        for s = idx
            y = data_with_missingness(s,:,j);
            t = time;
            valid = ~isnan(y);
            
            d = diff([0 valid 0]);
            runStarts = find(d==1);
            runEnds   = find(d==-1)-1;
            
            for r = 1:numel(runStarts)
                ts = runStarts(r):runEnds(r);
                plot(ax, t(ts), y(ts), 'Color',[groupColors(g,:) 0.8], ...
                     'LineWidth',1.2);
            end
        end
        
        % Labels and formatting
        if g==1, title(ax,sprintf('Score %d', j)); end
        if j==1, ylabel(ax,sprintf('Group %d', g)); end
        if g==5, xlabel(ax,'Timepoint'); end
        
        axis(ax,'tight','square','on');
        set(ax,'FontSize',8);
        hold(ax,'off');
    end
end

sgtitle('Longitudinal Trajectories by Group & Score (with Missingness)',...
        'FontSize',14);

% Save figure
saveas(gcf,'grouped_trajectories_panel_with_missingness.png');

%% export_data_to_xlsx
% Loop over each score
for j = 1:nScores
    % Extract 2D matrices for score j
    completeMat = squeeze(data(:, :, j));
    missingMat  = squeeze(data_with_missingness(:, :, j));

    % Create filenames
    completeFile = fullfile(folderPath, sprintf('Cog_%d_Complete.xlsx', j));
    missingFile  = fullfile(folderPath, sprintf('Cog_%d_Missingness.xlsx', j));

    % Write to XLSX
    writematrix(completeMat, completeFile);
    writematrix(missingMat,  missingFile);
end
subjGroupFile = fullfile(folderPath, 'Cog_SubjGroup.xlsx');
writematrix(subjGroup', subjGroupFile);
