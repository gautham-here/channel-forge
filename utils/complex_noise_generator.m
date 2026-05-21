function noise = complex_noise_generator(signalLength, noiseVariance)
    noise = sqrt(noiseVariance/2) * (randn(signalLength,1) + 1i*randn(signalLength,1));
end