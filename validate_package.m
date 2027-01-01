function report = validate_package()
%VALIDATE_PACKAGE Check packaged data and MATLAB dependencies without simulation.
root = fileparts(mfilename('fullpath'));
check_dependencies('plot');
check_dependencies('ensemble');
s = load(fullfile(root,'Data','results','CPU_dU_results.mat'));
assert(isequal(size(s.data_sens.f_anox), [1668,2000]), 'Unexpected archived ensemble size.');
names = fieldnames(s.data_sens);
for i = 1:numel(names)
    Y = s.data_sens.(names{i});
    assert(isequal(size(Y),[1668,2000]) && all(isfinite(Y),'all'), ...
        'Unexpected shape or nonfinite values: %s', names{i});
end
t = s.data_sens.time(:,1);
assert(all(diff(t)>0), 'Time must increase.');
assert(all(s.data_sens.O(1,:) >= .95 & s.data_sens.O(1,:) <= 1.05), 'O bounds.');
assert(all(s.data_sens.dA_forc(1,:) >= -60 & s.data_sens.dA_forc(1,:) <= -11), 'Carbon isotope bounds.');
carbon = trapz(t,s.data_sens.A_forc);
report.retainedMembers = size(s.data_sens.f_anox,2);
report.meanCarbonGtC = mean(carbon);
report.medianCarbonGtC = median(carbon);
report.twoSdCarbonGtC = 2*std(carbon);
report.legacyRepresentativeCarbonGtC = trapz(s.data_median.time,s.data_median.A_forc);
reference = readtable(fullfile(root,'Data','input','inverse_reference.csv'));
assert(isequal(size(reference), [378,201]), 'Reference CSV shape.');
assert(all(diff(reference.age_kyr)>0), 'Reference time must increase.');
parameters = readtable(fullfile(root,'Parameters','saved_ensemble_samples.csv'));
assert(height(parameters)==2000, 'Sample count.');
assert(max(abs(parameters.O_PAL' - s.data_sens.O(1,:))) < 1e-12, 'Saved O alignment.');
assert(max(abs(parameters.dA_forc_permil' - s.data_sens.dA_forc(1,:))) < 1e-12, 'Saved isotope alignment.');
assert(max(abs(parameters.integrated_carbon_GtC' - carbon)) < 1e-7, 'Saved carbon integral alignment.');
disp(report);
fprintf('Packaged ensemble and input checks passed. See Documentation/VERSION_RECONCILIATION.md for the reference version.\n');
end
