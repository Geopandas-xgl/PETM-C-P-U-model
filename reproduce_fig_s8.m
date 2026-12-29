function fig = reproduce_fig_s8(resultsFile, outputDir)
%REPRODUCE_FIG_S8 Plot the saved current ensemble; does not rerun the ODEs.
% Author adopted the saved 2000-member ensemble on 29 December 2026.
root = fileparts(mfilename('fullpath'));
oldPath = path;
cleanup = onCleanup(@() path(oldPath));
addpath(fullfile(root, 'Code'));
if nargin < 1 || isempty(resultsFile)
    resultsFile = fullfile(root, 'Data', 'results', 'CPU_dU_results.mat');
end
if nargin < 2 || isempty(outputDir), outputDir = fullfile(root, 'Output'); end
check_dependencies('plot');
if ~isfolder(outputDir), mkdir(outputDir); end
fig = CPU_plot(root, resultsFile, fullfile(outputDir, 'Fig_S8_final_2000'));
% Export at the reference size before displaying the figure interactively.
if usejava('desktop') && strcmp(get(groot,'DefaultFigureVisible'),'on')
    fig.Visible = 'on';
elseif nargout == 0
    close(fig);
end
end
