function equalized = mmse_equalizer(rx, h, noiseVariance)

equalized = (conj(h) ./ (abs(h).^2 + noiseVariance)) .* rx;

end