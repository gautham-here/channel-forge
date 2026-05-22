function [rxSignal, h, noiseVariance] = rayleigh_channel(txSignal, snr_db)

numSamples = length(txSignal);

h = (randn(numSamples,1) + 1i*randn(numSamples,1)) ./ sqrt(2);

fadeMask = rand(numSamples,1) < 0.05;

h(fadeMask) = h(fadeMask) * 0.2;

fadedSignal = h .* txSignal;

signalPower = mean(abs(fadedSignal).^2);

snrLinear = db_to_linear(snr_db);

noiseVariance = signalPower / (2 * snrLinear);

noise = complex_noise_generator(numSamples, noiseVariance);

rxSignal = fadedSignal + noise;

end