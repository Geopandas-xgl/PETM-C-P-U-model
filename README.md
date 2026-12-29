# PETM C–P–U model and Figure S8

This repository is the reproducibility archive for the carbon–phosphorus–uranium (C–P–U) simulations and comparison data used to investigate nutrient-driven seafloor anoxia during the PETM. It contains the current saved 2000-member ensemble, model equations, parameter documentation, selected observational data, and plotting code.

**Final Fig. S8:** The saved 2000-member ensemble was adopted on 29 December 2026. The figure reports a median integrated input of 7881 GtC and twice the sample standard deviation of 990 GtC. See [version history](Documentation/VERSION_RECONCILIATION.md).

## Contents

| Path | Contents |
| --- | --- |
| `Code/` | Model, pulse input, sampling, plotting, and all custom plotting helpers |
| `Data/input/` | Only the carbon records and inverse-model reference columns used by the plot |
| `Data/results/CPU_dU_results.mat` | Saved common-grid ensemble and legacy representative curves |
| `Data/results/senanal_results.mat` | Saved 2000 individual-run outputs on their original time grids |
| `Parameters/model_parameters.csv` | All active initialization assignments, units, derived settings, and equation constants |
| `Parameters/SI_Table_S7.csv` | Detailed parameter inventory retained in the archive |
| `Figure/` | Final Fig. S8 PDF, SVG, and PNG |
| `Parameters/sampling_scheme.csv` | Sampling bounds, parent-normal means and standard deviations |
| `Parameters/saved_ensemble_samples.csv` | Member-indexed oxygen, carbon isotope composition, reconstructed carbon scaling, integrated carbon |
| `Documentation/` | Data provenance, parameter interpretation, source changes, and verification results |
| `Output/` | Generated figures and new simulations; ignored by a future Git repository |
| `tools/` | Optional independent Python integrity and numerical audit |

## MATLAB requirements

Use MATLAB R2025a or newer for the supplied PDF, SVG, and PNG exporter. MATLAB R2025b is installed on the preparation computer. Running new simulations also requires Statistics and Machine Learning Toolbox (`normcdf`, `norminv`). The plotting path requires `prctile`; `check_dependencies` verifies function availability. The provided simulation driver is serial, so Parallel Computing Toolbox is not required.

No Excel installation, external MATLAB File Exchange helper, internet connection, other project directory, or color XML file is needed. CSV inputs replace only the workbook columns actually read by the source plot. Font appearance can vary across computers.

## Get the archived results

The two result files total approximately 549 MB and are stored with Git LFS.
With Git LFS installed, get the exact figure version with:

```bash
git lfs install
git clone --branch v1.0.0 https://github.com/Geopandas-xgl/PETM-C-P-U-model.git
cd PETM-C-P-U-model
git lfs pull
```

The LFS pull retrieves the actual MAT files. Ordinary GitHub source ZIPs may contain LFS pointers. Verify the result files using `MANIFEST.sha256` or the Python audit below.

## Plot the saved ensemble

Open MATLAB and change to this directory, then run:

```matlab
check_dependencies('plot');
reproduce_fig_s8;
```

This reads the archived results without rerunning the ODE model. It writes `Output/Fig_S8_final_2000.pdf`, `.svg`, and `.png`. The data and original reference artwork are not overwritten. The entry point locates inputs relative to its own directory. To call from another working directory, add this root directory to the MATLAB path.

Brown bands are nine nested pointwise percentile intervals: 0–100, 1–99, 2.5–97.5, 5–95, 10–90, 16–84, 25–75, 35–65, and 45–55. Black curves are pointwise ensemble medians. These are marginal intervals, not complete individual trajectories. Blue curves and bands are inverse-model reference results, not a newly run inverse model.

The panel-a carbon-total annotation reports the median integrated carbon across members ± twice the sample standard deviation. Black curves show pointwise medians. The legacy representative curves remain in the saved MAT file. See [parameter and method notes](Documentation/PARAMETERS_AND_METHODS.md).

## Run a new ensemble

First run a small smoke simulation:

```matlab
check_dependencies('ensemble');
folder = run_ensemble(2, 42);
reproduce_fig_s8(fullfile(folder, 'CPU_dU_results.mat'), folder);
```

For a new 2000-member ensemble:

```matlab
folder = run_ensemble(2000, 20261229);
```

This uses the same equations, input ranges, and truncated-normal sampler. Each new run has an explicit `twister` seed, MATLAB version, attempted/retained counts, failures, parameter structures, and sampled parameter CSV. Results go into a new `Output/ensemble_n..._seed...` directory; the driver refuses to overwrite an existing directory. Choose a new output directory to repeat the same seed. Serial execution may take substantial time for 2000 members.

**The historical random seed and parallel random streams were not saved.** A new seeded run is a new realization, not a bit-for-bit reconstruction of the saved 2000-member ensemble. The raw and common-grid historical results are therefore supplied unchanged. The C–P–U model is the scope of this package; rerunning the independent uranium inverse model is outside it.

## Verify the package

```matlab
validate_package;
```

For a MATLAB-independent file and numerical audit, Python with NumPy, SciPy, and pandas can run:

```text
python tools/verify_package.py
```

Python is optional and is not used by MATLAB plotting or simulations. Consult [the validation report](Documentation/VALIDATION.md) for checks actually completed, rather than treating file presence as proof of successful execution.

## Cite the archive

Use [v1.0.0](https://github.com/Geopandas-xgl/PETM-C-P-U-model/tree/v1.0.0) for Figure S8 and see [scientific source references](Documentation/REFERENCES.md). The archive has no separately assigned DOI. No new license is asserted for externally sourced materials.
