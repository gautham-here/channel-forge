function [rxSignal, h, noiseVariance] = rician_channel(txSignal, snr_db, K)

if nargin < 3
    K = 5;
end

snrLinear = 10^(snr_db/10);

signalPower = mean(abs(txSignal).^2);

noiseVariance = signalPower / (2 * snrLinear);

LOS = sqrt(K / (K + 1));

NLOS = sqrt(1 / (2 * (K + 1))) * ...
    (randn(size(txSignal)) + 1j * randn(size(txSignal)));

h = LOS + NLOS;

noise = sqrt(noiseVariance) * ...
    (randn(size(txSignal)) + 1j * randn(size(txSignal)));

rxSignal = h .* txSignal + noise;

end