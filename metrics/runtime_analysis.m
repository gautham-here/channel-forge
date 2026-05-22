function runtime = runtime_analysis(startTime)
    runtime = toc(startTime);
    fprintf('Execution Time: %.4f seconds\n',runtime);
end