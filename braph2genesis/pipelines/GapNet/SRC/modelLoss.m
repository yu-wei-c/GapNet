function [loss,gradientsE,gradientsD] = modelLoss(netE,netD,X,mask_gapnet)

% Forward through encoder.
[Z,mu,logSigmaSq] = forward(netE,X);

% Forward through decoder.
Y = forward(netD,Z);

X(mask_gapnet == 1) = 0;
Y(mask_gapnet == 1) = 0;

% get factor for considering the ratio of omitted features
factor = numel(mask_gapnet) / sum(mask_gapnet == 1, 'all');
 
% Calculate loss and gradients.
%loss = factor * elboLoss(Y,X,mu,logSigmaSq);
loss = elboLoss(Y,X,mu,logSigmaSq);
[gradientsE,gradientsD] = dlgradient(loss,netE.Learnables,netD.Learnables);

end
