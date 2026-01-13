function [Z, Y, masks, X_input, X_reconstructed] = vaeReconstructionMLP(netE, netD, mbq)

Z = [];
Y = [];
X_input = [];
X_reconstructed = [];
masks = [];

% Loop over mini-batches.
while hasdata(mbq)
    [X_individual, Y_individual, mask, ~] = next(mbq);
    
    X_input = cat(2, X_input, X_individual);
    masks = cat(2, masks, mask);
    X_individual(mask == 1) = 0;
    % Forward through encoder.
    %Z_individual = predict(netE,X_individual,Outputs='latentOuput');
    [Z_individual,mu,logSigmaSq] = predict(netE, X_individual);
    X_predict = predict(netD, Z_individual);
    X_reconstructed = cat(2, X_reconstructed, X_predict);

    % Extract and concatenate predictions.
    %Z = cat(2,Z,extractdata(Z_individual));
    Z = cat(2,Z,extractdata(mu));

    Y_individual = extractdata(gather(Y_individual));
    
    Y = cat(2,Y,Y_individual);
end

end
