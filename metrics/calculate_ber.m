function ber = calculate_ber(txBits, rxBits)
    numErrors = sum(txBits ~= rxBits);
    ber = numErrors / length(txBits);
end