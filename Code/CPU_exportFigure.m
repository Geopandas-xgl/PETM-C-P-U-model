function CPU_exportFigure(fig, outputStem)
%CPU_EXPORTFIGURE Final Figure S8 at 97.5 mm width, with editable vector text.
outputFolder = fileparts(outputStem);
if ~isempty(outputFolder) && ~isfolder(outputFolder), mkdir(outputFolder); end
drawnow;
for format = ["pdf","svg"]
    filename = outputStem + "." + format;
    timer = tic;
    exportgraphics(fig, filename, 'ContentType','vector', ...
        'BackgroundColor','white','Units','centimeters','Width',9.75, ...
        'Padding',0.10,'PreserveAspectRatio','on');
    info = dir(filename);
    fprintf('Final export: %s (%.2f s, %.2f MB)\n',filename,toc(timer),info.bytes/1e6);
end
exportgraphics(fig, outputStem + ".png", 'Resolution',600, ...
    'BackgroundColor','white','Units','centimeters','Width',9.75, ...
    'Padding',0.10,'PreserveAspectRatio','on');
end
