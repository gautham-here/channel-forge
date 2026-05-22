function equalizedSymbols = equalizer_factory(type, rxSignal, estimatedChannel, noiseVariance)
    switch upper(type)
        case 'ZF'
            equalizedSymbols = zf_equalizer(rxSignal, estimatedChannel);
        case 'MMSE'
            equalizedSymbols = mmse_equalizer(rxSignal, estimatedChannel, noiseVariance);
        otherwise
            error('Unsupported Equalizer');
    end
end