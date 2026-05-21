function txSymbols = qpsk_modulator(txBits)
    txBits = reshape(txBits, 2, []).';
    symbolMap = [1+1i;-1+1i;-1-1i;1-1i];
    indices = bi2de(txBits, 'left-msb') + 1;
    txSymbols = symbolMap(indices);
    txSymbols = txSymbols ./ sqrt(2);
end