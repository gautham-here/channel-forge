function [rxSignal, noiseVariance] = awgn_channel(txSignal, snr_db)
    signalPower = mean(abs(txSignal).^2);
    snrLinear = 10^(snr_db/10);
    noiseVariance = signalPower / snrLinear;
    noise = complex_noise_generator(length(txSignal), noiseVariance);
    rxSignal = txSignal + noise;
end