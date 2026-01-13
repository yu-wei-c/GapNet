%% EXAMPLE_VAE_GAPNET
% Script example pipeline for Variational Autoencoders with GapNet to
% handle missing data

clearvars %#ok<*NASGU>

%% Preprocess Data
% List all .xlsx files
folderPath = ['DATASETS' filesep 'Simulated_Cog' filesep 'Data_Complete']
files = dir(fullfile(folderPath, '*.xlsx'));
nFiles = numel(files);
if nFiles == 0
    error('No Excel files found in %s', folderPath);
end

% Process each file
for i = 1:nFiles
    fname = fullfile(folderPath, files(i).name);
    DataRange = 'A1:AD400'; % specify it so the function doesnt omit the first two rows as variable names
    D = readmatrix(fname, 'Range', DataRange);
    input_data(:, :, i) = D;

    % Compute missingness and mean
    missing_mask(:, :, i) = isnan(D);
end
folderPath = ['DATASETS' filesep 'Simulated_Cog' filesep 'Data_wLabels'];
label_fname = fullfile(folderPath, 'Cog_SubjGroup.xlsx');
input_label = readmatrix(label_fname);

%% Split Data into Training and Testing Sets
% concatenating the data
[nSubjects, nTimepoints, nScores] = size(input_data);
input_data = reshape(input_data, nSubjects, nTimepoints*nScores);
missing_mask = reshape(missing_mask, nSubjects, nTimepoints*nScores);
input_data = input_data';
missing_mask = missing_mask';

input_min = min(input_data);     % 1×D
input_max = max(input_data);     % 1×D

input_data = normalize(input_data, 'scale');

%% Train VAE Model
num_epochs = 400;
imputation_method = 'gapnet'; 
%folder_path_exported = train_vae(input_data, input_label, missing_mask, num_epochs, imputation_method)

%% Visualize Latent Space Clustering
folder_path_exported = ['RESULTS' filesep 'gapnet_missing' filesep 'trained_vae_gapnet_epochs_200.mat'];
evaluate_vae(folder_path_exported, input_data, missing_mask, input_label, imputation_method, input_min, input_max);

%% Evaluate Reconstructions and Compare Mean Absolute Error
