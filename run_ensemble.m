function outputFolder = run_ensemble(nRuns, seed, outputFolder)
%RUN_ENSEMBLE Make a new, explicitly seeded serial Monte Carlo ensemble.
% run_ensemble(2,42) is a smoke run. Default is 2000 members, seed 20261229.
% Saved historical data are never overwritten. New seeds do not recreate the
% unrecorded historical random stream. Equations and sampling are unchanged.
if nargin < 1 || isempty(nRuns), nRuns = 2000; end
if nargin < 2 || isempty(seed), seed = 20261229; end
validateattributes(nRuns, {'numeric'}, {'scalar','integer','positive'});
validateattributes(seed, {'numeric'}, {'scalar','integer','nonnegative','<=',2^32-1});
root = fileparts(mfilename('fullpath'));
if nargin < 3 || isempty(outputFolder)
    outputFolder = fullfile(root, 'Output', sprintf('ensemble_n%d_seed%d', nRuns, seed));
end
assert(~isfolder(outputFolder), 'CPU:OutputExists', ...
    'Output folder exists. Choose a new outputFolder to avoid overwriting a run.');
oldPath = path;
oldRng = rng;
cleanupPath = onCleanup(@() path(oldPath));
cleanupRng = onCleanup(@() rng(oldRng));
addpath(fullfile(root, 'Code'));
check_dependencies('ensemble');
mkdir(outputFolder);
rng(seed, 'twister');
metadata.seed = seed;
metadata.rngStart = rng;
metadata.matlabVersion = version;
metadata.created = char(datetime('now', 'Format','yyyy-MM-dd HH:mm:ss'));
metadata.requestedRuns = nRuns;
metadata.driver = 'serial; original parameter ranges and truncated-normal sampler';
members = cell(1,nRuns);
parameterSets = cell(1,nRuns);
successID = false(1,nRuns);
errors = strings(1,nRuns);
for N = 1:nRuns
    fprintf('C-P-U member %d / %d\n', N, nRuns);
    try
        [members{N}, parameterSets{N}] = CPU_initial();
        successID(N) = members{N}.A_total(1) >= 0;
    catch ME
        errors(N) = string(getReport(ME, 'extended', 'hyperlinks','off'));
        warning('CPU:MemberFailed', 'Member %d: %s', N, ME.message);
    end
end
metadata.rngEnd = rng;
metadata.retainedRuns = nnz(successID);
save(fullfile(outputFolder,'run_log.mat'), 'metadata','successID','errors','parameterSets','-v7');
assert(any(successID), 'CPU:NoSuccessfulRuns', 'All members failed; see run_log.mat.');
run = [members{successID}];
save(fullfile(outputFolder,'senanal_results.mat'), 'run','metadata','-v7');
% Preserve the legacy common-grid interpolation and representative selection.
tgrid = run(1).time;
names = fieldnames(run);
data_sens = struct();
data_median = struct();
for i = 1:numel(names)
    name = names{i};
    Y = NaN(numel(tgrid), numel(run));
    for N = 1:numel(run)
        Y(:,N) = interp1(run(N).time, run(N).(name), tgrid);
    end
    data_sens.(name) = Y;
    summed = sum(Y, 'omitnan');
    [~,idx] = min(abs(summed - median(summed)));
    data_median.(name) = Y(:,idx);
end
save(fullfile(outputFolder,'CPU_dU_results.mat'), 'data_sens','data_median','metadata','-v7');
ids = find(successID)';
p = parameterSets(successID);
samples = table(ids, cellfun(@(x) x.k_A_forc,p)', ...
    cellfun(@(x) x.dA_forc,p)', cellfun(@(x) x.O,p)', ...
    'VariableNames', {'attempt','k_A_forc','dA_forc_permil','O_PAL'});
writetable(samples, fullfile(outputFolder,'sampled_parameters.csv'));
fprintf('Saved %d / %d retained members to %s\n', nnz(successID), nRuns, outputFolder);
end
