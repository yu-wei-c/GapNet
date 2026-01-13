function [Z, Y, X_input, X_reconstructed] = encoderPredictionsMLP(netE, mbq)

Z = [];
Y = [];
X_input = [];
X_reconstructed = [];

% Loop over mini-batches.
while hasdata(mbq)
    [X_individual, Y_individual, mask, ~] = next(mbq);
    
    X_input = cat(2, X_input, X_individual);
    
    X_individual(mask == 1) = 0;
    % Forward through encoder.
    %Z_individual = predict(netE,X_individual,Outputs='latentOuput');
    [Z_individual,mu,logSigmaSq] = predict(netE,X_individual);
    
    % Extract and concatenate predictions.
    %Z = cat(2,Z,extractdata(Z_individual));
    Z = cat(2,Z,extractdata(mu));

    Y_individual = extractdata(gather(Y_individual));
    
    Y = cat(2,Y,Y_individual);
end

end
