function config = simulation_config()
    config.seed = 42;
    config.modulation = 'QPSK';
    config.numBits = 1e5;
    config.snr_db = 0:2:20;
    config.symbolRate = 1e6;
    config.enablePlots = true;
    config.resultsPath = 'results/';
end