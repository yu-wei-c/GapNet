function file_path_exported = train_vae(input_data, input_label, missing_mask, num_epochs, imputation_method)

%% Sanity check
% check if missing_mask has the same shape as of input_data
% show the missingness of the data

%% coonfig the imputation method
gapnet_loss = false;
switch imputation_method
    case 'gapnet'
        gapnet_loss = true;
        input_data(missing_mask == 1) = 0;

    case 'fill_knn'
        num_partition = 100;
        num_data_partition = floor(length(input_data)/num_partition);
        input_data(missing_mask == 1) = NaN;

        input_data = input_data';
        d1 = @(x,~) sum(abs(diff(x)),'omitnan');
        dinf = @(x,isNaN) norm(diff(x(:,~isNaN(1,:))),'inf');
        for i = 1:num_partition
            idx_start = 1 + (i - 1)*num_data_partition;
            idx_end = i*num_data_partition;
            if i == num_partition
                idx_end = length(input_data);
            end
            input_data(idx_start:idx_end, :) = fillmissing(XTrain(idx_start:idx_end, :),'knn','Distance',d1);
        end
        input_data = input_data';

    case 'fill_zero'
        input_data(missing_mask == 1) = NaN;
        input_data = input_data';
        input_data = fillmissing(input_data, 'constant', 0);
        input_data = input_data';
        
    case 'fill_mean'
        input_data(missing_mask == 1) = NaN;
        input_data = input_data';
        input_data = fillmissing(input_data, 'movmean', length(input_data));
        input_data = input_data';

    case 'fill_median'
        input_data(missing_mask == 1) = NaN;
        input_data = input_data';
        input_data = fillmissing(input_data, 'movmedian', length(input_data));
        input_data = input_data';
end

%% combine both mask and input data
XTrain(:, :, 1) = input_data;
XTrain(:, :, 2) = missing_mask;
XTrain(:, :, 3) = missing_mask;
YTrain = input_label;

%% NN architecture
numLatentChannels = 2;
featureSize = size(input_data, 1);

layersE = [
    featureInputLayer(featureSize, Normalization="none")
    fullyConnectedLayer(16)
    leakyReluLayer(0.2)
    fullyConnectedLayer(2*numLatentChannels, 'Name', 'latentOuput')
    samplingLayer];

layersD = [
    featureInputLayer(numLatentChannels, Normalization="none")
    leakyReluLayer(0.2)
    fullyConnectedLayer(16)
    fullyConnectedLayer(featureSize)
    leakyReluLayer(1)];

netE = dlnetwork(layersE);
netD = dlnetwork(layersD);

%% training
numEpochs = num_epochs;
miniBatchSize = 128;
learnRate = 1e-3;

dsXTrain = arrayDatastore(XTrain, IterationDimension=2);
dsYTrain = arrayDatastore(YTrain);
dsTrain = combine(dsXTrain, dsYTrain);

numOutputs = 4;

mbq = minibatchqueue(dsTrain, numOutputs, ...
    MiniBatchSize = miniBatchSize, ...
    MiniBatchFcn=@preprocessMiniBatchMLP, ...
    MiniBatchFormat=["CB", "", "CB", "CB"], ...
    PartialMiniBatch="discard");

trailingAvgE = [];
trailingAvgSqE = [];
trailingAvgD = [];
trailingAvgSqD = [];

numObservationsTrain = size(XTrain, 2);
numIterationsPerEpoch = ceil(numObservationsTrain / miniBatchSize);
numIterations = numEpochs * numIterationsPerEpoch;

monitor = trainingProgressMonitor( ...
    Metrics="Loss", ...
    Info="Epoch", ...
    XLabel="Iteration");

epoch = 0;
iteration = 0;

% Loop over epochs.
while epoch < numEpochs && ~monitor.Stop
    epoch = epoch + 1;

    % Shuffle data.
    shuffle(mbq);

    % Loop over mini-batches.
    while hasdata(mbq) && ~monitor.Stop
        iteration = iteration + 1;

        % Read mini-batch of data.
        [X, Y, mask_gapnet, ~] = next(mbq);
        
        X(mask_gapnet == 1) = 0;

        % Evaluate loss and gradients.
        [loss,gradientsE,gradientsD] = dlfeval(@modelLoss,netE,netD,X,mask_gapnet);

        % Update learnable parameters.
        [netE,trailingAvgE,trailingAvgSqE] = adamupdate(netE, ...
            gradientsE,trailingAvgE,trailingAvgSqE,iteration,learnRate);

        [netD, trailingAvgD, trailingAvgSqD] = adamupdate(netD, ...
            gradientsD,trailingAvgD,trailingAvgSqD,iteration,learnRate);

        % Update the training progress monitor. 
        recordMetrics(monitor,iteration,Loss=loss);
        updateInfo(monitor,Epoch=epoch + " of " + numEpochs);
        monitor.Progress = 100*iteration/numIterations;
    end
end

folder_path_exported = ['RESULTS' filesep char(imputation_method)];

mkdir(folder_path_exported)

file_path_exported = [folder_path_exported filesep 'trained_vae_' char(imputation_method) '_epochs_' num2str(numEpochs) '.mat'];

save(file_path_exported)
end
