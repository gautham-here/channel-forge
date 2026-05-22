function equalizedSignal = zf_equalizer(receivedSignal, channelResponse)

epsilon = 1e-10;
threshold = 0.03;

smallIdx = abs(channelResponse) < threshold;

channelResponse(smallIdx) = ...
    threshold .* exp(1j * angle(channelResponse(smallIdx)));

equalizedSignal = receivedSignal ./ (channelResponse + epsilon);

end