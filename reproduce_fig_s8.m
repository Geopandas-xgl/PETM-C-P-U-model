function fig = reproduce_fig_s8(resultsFile, outputDir)
%REPRODUCE_FIG_S8 Plot the archived ensemble or a supplied common-grid MAT file.
% Pass a resultsFile and outputDir to export Fig_S8_custom in a separate folder.
root = fileparts(mfilename('fullpath'));
oldPath = path;
cleanup = onCleanup(@() path(oldPath));
addpath(fullfile(root, 'Code'));
isArchived = nargin < 1 || isempty(resultsFile);
if isArchived
    resultsFile = fullfile(root, 'Data', 'results', 'CPU_dU_results.mat');
end
if nargin < 2 || isempty(outputDir), outputDir = fullfile(root, 'Output'); end
check_dependencies('plot',resultsFile);
if ~isfolder(outputDir), mkdir(outputDir); end
if isArchived
    stem = 'Fig_S8_final_2000';
else
    stem = 'Fig_S8_custom';
end
fig = CPU_plot(root, resultsFile, fullfile(outputDir, stem));
% Export at the reference size before displaying the figure interactively.
if usejava('desktop') && strcmp(get(groot,'DefaultFigureVisible'),'on')
    fig.Visible = 'on';
elseif nargout == 0
    close(fig);
end
end
