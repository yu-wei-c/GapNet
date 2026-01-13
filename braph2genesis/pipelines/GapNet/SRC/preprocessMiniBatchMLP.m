function [X, Y, mask_gapnet, mask_missing_channel] = preprocessMiniBatchMLP(XCell, YCell)

% Concatenate.
%X = cat(4,XCell{:});
data = cat(2,XCell{:});

X = data(:, :, 1);
mask_gapnet = data(:, :, 2);
mask_missing_channel = data(:, :, 3);

% Extract label data from cell and concatenate.
Y = cat(2,YCell{:});

% One-hot encode labels.
%Y = onehotencode(Y,1);

end
