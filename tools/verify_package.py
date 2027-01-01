"""Independent local file and numerical audit. Requires numpy, scipy, pandas.

Run from any working directory. Does not edit the saved input files or contact
the network. Writes only Output/python_validation.json.
"""
from pathlib import Path
import hashlib
import json
import platform
import sys

import numpy as np
import pandas as pd
import scipy
from scipy.io import loadmat

ROOT = Path(__file__).resolve().parents[1]


def pulse_coefficients(total, fraction, t_fraction):
    beta = 4 / t_fraction

    def polynomial(b):
        z = t_fraction * b
        return 24 - (z**4 + 4*z**3 + 12*z*z + 24*z + 24)*np.exp(-z)

    for delta, tolerance in [(1e-6, .1), (1e-7, .01)]:
        for _ in range(1000000):
            value = polynomial(beta)
            if abs(fraction*24 - value) <= tolerance:
                break
            beta += -delta if fraction*24 < value else delta
        else:
            raise AssertionError('Pulse coefficient solver did not converge')
    return total / 24 * beta**5, beta


def pulse(time, total_gtc, start, end, t_fraction):
    A, B = pulse_coefficients(total_gtc/12*1e15, .1, t_fraction)
    out = np.zeros_like(time, dtype=float)
    select = (time >= start) & (time <= end)
    dt = time[select] - start
    out[select] = A * dt**4 * np.exp(-B*dt) * 12/1e15
    return out


def main():
    required = ['reproduce_fig_s8.m', 'run_ensemble.m', 'check_dependencies.m',
                'validate_package.m', 'README.md', 'Parameters/model_parameters.csv',
                'Parameters/sampling_scheme.csv', 'Parameters/saved_ensemble_samples.csv']
    for name in required:
        assert (ROOT/name).is_file(), f'Missing {name}'
    manifest_count = 0
    for line in (ROOT/'MANIFEST.sha256').read_text(encoding='utf-8').splitlines():
        digest, name = line.split('  ', 1)
        with (ROOT/name).open('rb') as handle:
            if handle.read(42).startswith(b'version https://git-lfs.github.com/'):
                raise ValueError(f'{name} is a Git LFS pointer. Run git lfs pull in the clone.')
            handle.seek(0)
            actual = hashlib.file_digest(handle, 'sha256').hexdigest()
        assert actual == digest, f'Checksum mismatch: {name}'
        manifest_count += 1
    provenance = json.loads((ROOT/'Documentation/source_files.json').read_text())
    for row in provenance['byte_identical_copies']:
        with (ROOT/row['destination']).open('rb') as handle:
            assert hashlib.file_digest(handle,'sha256').hexdigest() == row['sha256']

    s = loadmat(ROOT/'Data/results/CPU_dU_results.mat', simplify_cells=True)
    data = s['data_sens']
    assert data['f_anox'].shape == (1668,2000)
    for key, value in data.items():
        assert value.shape == (1668,2000), key
        assert np.isfinite(value).all(), key
    time = data['time'][:,0]
    assert np.all(np.diff(time)>0)
    np.testing.assert_allclose(data['time'], time[:,None] + np.zeros((1,2000)), atol=1e-9)
    assert np.array_equal(data['time_kyr'][:,0][[0,-1]], [-50,450])
    for key, low, high in [('O',.95,1.05), ('dA_forc',-60,-11)]:
        assert np.all((data[key]>=low) & (data[key]<=high)), key
        np.testing.assert_allclose(data[key], np.broadcast_to(data[key][0,:], data[key].shape))
    samples = pd.read_csv(ROOT/'Parameters/saved_ensemble_samples.csv')
    np.testing.assert_array_equal(samples.member, np.arange(1,2001))
    np.testing.assert_allclose(samples.O_PAL,data['O'][0,:],atol=1e-14)
    np.testing.assert_allclose(samples.dA_forc_permil,data['dA_forc'][0,:],atol=1e-12)
    scale = samples.k_A_forc_reconstructed.to_numpy()
    assert np.all((scale>=.75) & (scale<=1))
    # Check original formulas against archived fluxes, not just documented bounds.
    # This checks all archived members against both active pulse formulas.
    first = pulse(time,3000,40000,120000,5000)
    second = pulse(time,6000,50000,170000,20000)
    first_err = np.max(np.abs(data['A_meth'] - first[:,None]*scale))
    second_err = np.max(np.abs(data['A_mett'] - second[:,None]*scale))
    assert first_err < 1e-12, first_err
    assert second_err < 1e-12, second_err
    np.testing.assert_allclose(data['A_forc'],data['A_meth']+data['A_mett'],atol=1e-12)
    carbon = np.trapezoid(data['A_forc'],time,axis=0)
    np.testing.assert_allclose(samples.integrated_carbon_GtC,carbon,atol=1e-8)

    raw = loadmat(ROOT/'Data/results/senanal_results.mat', simplify_cells=True)['run']
    assert len(raw) == 2000
    # Verify member correspondence and interpolation for beginning/middle/end.
    for column in [0,999,1999]:
        run = raw[column]
        assert np.all(np.diff(run['time'])>0)
        for name in data:
            expected = np.interp(time,run['time'],run[name])
            np.testing.assert_allclose(data[name][:,column],expected,rtol=1e-10,atol=1e-9,
                                       err_msg=f'{name} member {column+1}')
    reference = pd.read_csv(ROOT/'Data/input/inverse_reference.csv')
    assert reference.shape == (378,201)
    assert np.isfinite(reference.to_numpy()).all()
    assert np.all(np.diff(reference.age_kyr)>0)
    assert len(pd.read_csv(ROOT/'Data/input/tingri_carbon.csv')) == 80
    assert len(pd.read_csv(ROOT/'Data/input/site690_carbon.csv')) == 1926
    for forbidden in ['tight_subplot(', 'readtable("Data\\', 'Isson-2018-Science.xml']:
        assert forbidden not in (ROOT/'Code/CPU_plot.m').read_text(encoding='utf-8')
    for file in ROOT.rglob('*.m'):
        text = file.read_text(encoding='utf-8')
        assert 'C:\\Users\\' not in text and 'C:/Users/' not in text, file

    report = {'status':'passed', 'python':sys.version.split()[0], 'platform':platform.system(),
              'numpy':np.__version__, 'scipy':scipy.__version__, 'pandas':pd.__version__,
              'manifest_files_verified':manifest_count, 'retained_members':len(raw),
              'ensemble_shape':list(data['f_anox'].shape),
              'mean_carbon_GtC':float(np.mean(carbon)),
              'median_carbon_GtC':float(np.median(carbon)),
              'representative_carbon_GtC':float(np.trapezoid(s['data_median']['A_forc'],s['data_median']['time'])),
              'two_sd_carbon_GtC':float(2*np.std(carbon,ddof=1)),
              'max_flux_formula_error_GtC_per_yr':{'first_pulse':float(first_err),'second_pulse':float(second_err)},
              'raw_interpolation_checked_members':[1,1000,2000],
              'notes':'Numerical/data audit only. MATLAB execution status is recorded separately.'}
    (ROOT/'Output').mkdir(exist_ok=True)
    (ROOT/'Output/python_validation.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    if not __debug__:
        sys.exit('Run without Python optimization so the audit assertions are active.')
    main()
