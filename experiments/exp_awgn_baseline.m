function exp_awgn_baseline(config)

logger('Starting AWGN Baseline Experiment');

seed_initializer(config.seed);

snr_db = config.snr_db;

numSymbols = config.num_symbols;

berValues = zeros(size(snr_db));

finalRxSymbols = [];

for idx = 1:length(snr_db)

    snr = snr_db(idx);

    txBits = randi([0 1], numSymbols * 2, 1);

    txSymbols = qpsk_modulator(txBits);

    rxSignal = awgn_channel(txSymbols, snr);

    rxBits = qpsk_demodulator(rxSignal);

    ber = calculate_ber(txBits, rxBits);
    berValues(idx) = max(ber, 1e-6);

    fprintf( ...
        'SNR = %d dB | BER = %.6e\n', ...
        snr, ...
        berValues(idx));

    if snr == 20
        finalRxSymbols = rxSignal;
    end

end

plot_ber_curve( ...
    snr_db, ...
    berValues, ...
    'AWGN BER Performance', ...
    'QPSK over AWGN', ...
    'results/figures/awgn/awgn_ber.png');

plot_constellation( ...
    finalRxSymbols, ...
    'AWGN Constellation at 20 dB', ...
    'results/figures/awgn/awgn_constellation.png');

logger('AWGN Baseline Experiment Completed');

end