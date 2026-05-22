function plot_channel_response(h, titleText, savePath)

fig = figure( ...
    'Name', titleText, ...
    'NumberTitle', 'off');

subplot(2,1,1);

plot(abs(h(1:2000)));

grid on;

title([titleText ' Magnitude']);

xlabel('Sample Index');
ylabel('Magnitude');

subplot(2,1,2);

plot(angle(h(1:2000)));

grid on;

title([titleText ' Phase']);

xlabel('Sample Index');
ylabel('Phase');

save_figure(fig, savePath);

end