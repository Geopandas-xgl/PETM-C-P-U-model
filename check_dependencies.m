function report = check_dependencies(mode, resultsFile)
%CHECK_DEPENDENCIES Check files, MATLAB functions, and local helper resolution.
% Use 'plot' with an optional resultsFile, or 'ensemble' for new simulations.
if nargin < 1, mode = 'plot'; end
assert(ismember(string(mode), ["plot","ensemble"]), 'CPU:Mode', 'Use plot or ensemble.');
root = fileparts(mfilename('fullpath'));
oldPath = path;
cleanup = onCleanup(@() path(oldPath));
addpath(fullfile(root, 'Code'));
helpers = {'CPU_initial','CPU_equations','InitRel','rand_normal_2sd', ...
    'CPU_plot','CPU_plotEnsemble','CPU_exportFigure','CPU_axes', ...
    'CPU_ticklabels','BorderLine1','apply_s8_type', ...
    'add_s8_stage_strip','add_s8_model_key'};
for i = 1:numel(helpers)
    expected = fullfile(root,'Code',[helpers{i} '.m']);
    assert(isfile(expected) && strcmpi(which(helpers{i}), expected), ...
        'CPU:Helper', 'Missing or shadowed package helper: %s', helpers{i});
end
if strcmp(mode, 'plot')
    % SVG export via exportgraphics is used by this package.
    assert(~isMATLABReleaseOlderThan('R2025a'), 'CPU:Version', ...
        'Plotting with SVG export requires MATLAB R2025a or later.');
    if nargin < 2 || isempty(resultsFile)
        resultsFile = fullfile(root,'Data','results','CPU_dU_results.mat');
    end
    assert(isfile(resultsFile), 'CPU:MissingResults', 'Missing ensemble file: %s', resultsFile);
    info = dir(resultsFile);
    if info.bytes < 1024 && startsWith(fileread(resultsFile),'version https://git-lfs.github.com/spec/')
        error('CPU:LFSPointer', ['%s is a Git LFS pointer. Clone the repository with Git LFS ', ...
            'and run git lfs pull, or supply a local ensemble MAT file.'], resultsFile);
    end
    vars = who('-file',resultsFile);
    assert(all(ismember({'data_sens','data_median'},vars)), 'CPU:ResultsFormat', ...
        'Expected data_sens and data_median in %s.', resultsFile);
    files = {'Data/input/tingri_carbon.csv', ...
        'Data/input/site690_carbon.csv', 'Data/input/inverse_reference.csv'};
    functions = {'prctile','exportgraphics','readtable'};
else
    files = {'Parameters/model_parameters.csv'};
    functions = {'ode15s','normcdf','norminv','interp1'};
end
for i = 1:numel(files)
    assert(isfile(fullfile(root,files{i})), 'CPU:Data', 'Missing data: %s', files{i});
end
for i = 1:numel(functions)
    assert(~isempty(which(functions{i})), 'CPU:Function', ...
        'Missing MATLAB function/toolbox: %s', functions{i});
end
if strcmp(mode,'ensemble')
    assert(license('test','Statistics_Toolbox'), 'CPU:Statistics', ...
        'Statistics and Machine Learning Toolbox is required for normcdf/norminv.');
end
report.mode = mode;
report.matlabVersion = version;
report.packageFilesPresent = true;
report.helpersResolveInsidePackage = true;
report.requiredFunctionsPresent = true;
fprintf('Dependency check passed (%s): %s\n', mode, version);
end
