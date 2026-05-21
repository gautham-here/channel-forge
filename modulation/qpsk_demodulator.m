function rxBits = qpsk_demodulator(rxSymbols)
    rxSymbols = rxSymbols .* sqrt(2);
    rxBits = zeros(length(rxSymbols)*2,1);
    for k = 1:length(rxSymbols)
        realPart = real(rxSymbols(k));
        imagPart = imag(rxSymbols(k));
        % Match EXACT mapping used in modulator
        if realPart >= 0 && imagPart >= 0
            bits = [0 0];
        elseif realPart < 0 && imagPart >= 0
            bits = [0 1];
        elseif realPart < 0 && imagPart < 0
            bits = [1 0];
        else
            bits = [1 1];
        end
        rxBits(2*k-1:2*k) = bits;
    end
end