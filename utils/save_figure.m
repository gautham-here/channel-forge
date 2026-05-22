function save_figure(figHandle, savePath)

folderPath = fileparts(savePath);

if ~exist(folderPath, 'dir')
    mkdir(folderPath);
end
set(gcf,'toolbar','none');
exportgraphics( ...
    figHandle, ...
    savePath, ...
    'Resolution', 300);

end