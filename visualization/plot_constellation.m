function plot_constellation(symbols, titleText, savePath)

fig = figure( ...
    'Name', titleText, ...
    'NumberTitle', 'off');

scatter( ...
    real(symbols), ...
    imag(symbols), ...
    8, ...
    'filled');

grid on;
axis square;
xlim([-2 2]);
ylim([-2 2]);
xlabel('In-Phase');
ylabel('Quadrature');

title(titleText);

save_figure(fig, savePath);

end