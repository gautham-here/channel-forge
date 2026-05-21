function plot_ber_curve(snr_db, berValues)
    figure;
    semilogy(snr_db, berValues, '-o', 'LineWidth', 2);
    grid on;
    xlabel('SNR (dB)');
    ylabel('Bit Error Rate (BER)');
    title('BER vs SNR');
    saveas(gcf, 'results/figures/ber_curve.png');
end