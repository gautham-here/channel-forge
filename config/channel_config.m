function channel = channel_config()
    channel.type = 'AWGN';
    channel.pathDelays = [];
    channel.avgPathGains = [];
    channel.maxDopplerShift = 0;
end