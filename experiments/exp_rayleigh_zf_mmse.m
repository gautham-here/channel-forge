    function exp_rayleigh_zf_mmse(config)

    logger('Starting Rayleigh ZF/MMSE Experiment');

    seed_initializer(config.seed);

    snr_db = config.snr_db;

    numSymbols = config.num_symbols;

    zfBer = zeros(size(snr_db));
    mmseBer = zeros(size(snr_db));

    for idx = 1:length(snr_db)

        snr = snr_db(idx);

        txBits = randi([0 1], numSymbols * 2, 1);
        txSymbols = qpsk_modulator(txBits);

        [rxSignal, h, noiseVariance] = rayleigh_channel(txSymbols, snr);
        estErrorVariance = 0.15;
        h_est = h + sqrt(estErrorVariance/2) * (randn(size(h)) + 1j*randn(size(h)));

        zfEqualized = zf_equalizer(rxSignal, h_est);
        mmseEqualized = mmse_equalizer(rxSignal, h_est, noiseVariance);

        zfBits = qpsk_demodulator(zfEqualized);

        mmseBits = qpsk_demodulator(mmseEqualized);

        zfB = calculate_ber(txBits, zfBits);
        zfBer(idx) = max(zfB, 1e-6);
        mmseB = calculate_ber(txBits, mmseBits);
        mmseBer(idx) = max(mmseB, 1e-6);

        fprintf( ...
            'SNR = %d dB | ZF BER = %.6e | MMSE BER = %.6e\n', ...
            snr, ...
            zfBer(idx), ...
            mmseBer(idx));

    end

    plot_equalizer_comparison( ...
        snr_db, ...
        zfBer, ...
        mmseBer, ...
        'Rayleigh Fading: ZF vs MMSE', ...
        'results/figures/rayleigh/rayleigh_ber.png');

    plot_constellation( ...
        zfEqualized, ...
        'Rayleigh ZF Equalized Constellation', ...
        'results/figures/rayleigh/rayleigh_zf_constellation.png');
    
    plot_constellation( ...
        mmseEqualized, ...
        'Rayleigh MMSE Equalized Constellation', ...
        'results/figures/rayleigh/rayleigh_mmse_constellation.png');
    
    plot_channel_response( ...
        h, ...
        'Rayleigh Channel', ...
        'results/figures/rayleigh/rayleigh_channel.png');

    logger('Rayleigh Experiment Completed');

    end