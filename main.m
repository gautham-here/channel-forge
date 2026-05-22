clc;
clear;
close all;

if ~exist('results', 'dir')
    mkdir('results');
end

if ~exist('results/logs', 'dir')
    mkdir('results/logs');
end

if ~exist('results/figures', 'dir')
    mkdir('results/figures');
end

startup;

disp('========================================');
disp(' Channel Forge Initialized Successfully ');
disp('========================================');

disp('Running Channel Forge...');
disp('----------------------------------------');

config = simulation_config();

experimentRegistry = experiment_registry();

for i = 1:length(experimentRegistry)

    experimentName = experimentRegistry{i}.name;
    experimentFunction = experimentRegistry{i}.handle;

    fprintf('Running Experiment: %s\n', experimentName);
    disp('----------------------------------------');

    experimentFunction(config);

end

disp('========================================');
disp(' All Experiments Completed ');
disp('========================================');