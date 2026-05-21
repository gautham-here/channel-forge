function logger(message)
    timestamp = char(datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss'));
    fprintf('[%s] %s\n', timestamp, message);
end