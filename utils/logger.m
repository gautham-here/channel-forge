function logger(message)
    timestamp = string(datetime('now', 'TimeZone', 'local', 'Format', 'yyyy-MM-dd HH:mm:ss'));
    formattedMessage = sprintf( ...
        '[%s] %s\n', ...
        timestamp, ...
        message);

    fprintf(formattedMessage);

    logFolder = 'results/logs';

    if ~exist(logFolder, 'dir')
        mkdir(logFolder);
    end

    logFile = fullfile( ...
        logFolder, ...
        'simulation_log.txt');

    fid = fopen(logFile, 'a');
    fprintf(fid, formattedMessage);
    fclose(fid);
end