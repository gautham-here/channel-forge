function exp_awgn_baseline(config)
    logger('Starting AWGN Baseline Experiment');
    seed_initializer(config.seed);
    txBits = randi([0 1], config.numBits, 1);
    txSymbols = qpsk_modulator(txBits);
    berValues = zeros(length(config.snr_db),1);
    for idx = 1:length(config.snr_db)
        snr = config.snr_db(idx);
        [rxSignal, ~] = awgn_channel(txSymbols, snr);
        rxBits = qpsk_demodulator(rxSignal);
        ber = calculate_ber(txBits, rxBits);
        berValues(idx) = ber;
        fprintf('SNR = %d dB | BER = %e\n', snr, ber);
    end
    if config.enablePlots
        plot_ber_curve(config.snr_db, berValues);
        plot_constellation(rxSignal, ...
            ['Received Constellation at ', num2str(snr), ' dB']);
    end
    logger('AWGN Baseline Experiment Completed');
end