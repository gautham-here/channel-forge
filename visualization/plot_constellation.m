function plot_constellation(rxSymbols, titleText)
    figure;
    plot(real(rxSymbols), imag(rxSymbols), '.');
    grid on;
    axis square;
    xlabel('In-Phase');
    ylabel('Quadrature');
    title(titleText);
end