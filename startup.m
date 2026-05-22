addpath(genpath(pwd));

requiredFolders = {
    'results',
    'results/figures',
    'results/metrics',
    'results/logs',
    'results/exported_data',
    'results/checkpoints'
};

for i = 1:length(requiredFolders)

    if ~exist(requiredFolders{i}, 'dir')
        mkdir(requiredFolders{i});
    end

end

seed_initializer(42);