# PETM C–P–U Model

[← PETM-Seafloor-Deoxygenation](https://github.com/Geopandas-xgl/PETM-Seafloor-Deoxygenation) · Guide to all five repositories

This MATLAB box model simulates coupled carbon, phosphorus, and uranium cycling during the Paleocene–Eocene Thermal Maximum (PETM). It adapts the framework introduced for Oceanic Anoxic Event 2 by Clarkson et al. (2018) and subsequently applied to the PETM by Clarkson et al. (2021). See the [model methods](Documentation/PARAMETERS_AND_METHODS.md) for the PETM configuration and implementation details. [Clarkson et al. (2018)](https://doi.org/10.1073/pnas.1715278115) · [Clarkson et al. (2021)](https://doi.org/10.1038/s41467-020-20486-5)

## Figure S8 and the archived ensemble

[Version v1.0.0](https://github.com/Geopandas-xgl/PETM-C-P-U-model/tree/v1.0.0) archives the 2,000 simulations used for Supplementary Figure S8 and the original plot. The `main` branch uses the same simulations for the revised figure shown below. Download the revised figure as a [PNG](Figure/Fig_S8_final_2000.png), [PDF](Figure/Fig_S8_final_2000.pdf), or [SVG](Figure/Fig_S8_final_2000.svg). The saved ensemble gives a median cumulative carbon input of 7,881 GtC, with twice the sample standard deviation equal to 990 GtC. See the [archived ensemble summary](Documentation/VERSION_RECONCILIATION.md) for the time axis, uncertainty bands, and numerical results.

## Reproduce the figure

**Use Git LFS and MATLAB R2025a or later.** A source ZIP may contain small text pointers in place of the MAT files. The two archived MAT files total about 549 MB. Plotting uses `CPU_dU_results.mat` and the comparison CSV files. The full Python audit also reads the raw members in `senanal_results.mat`.

Run the following commands in a terminal.

```bash
git lfs install
git clone --branch main https://github.com/Geopandas-xgl/PETM-C-P-U-model.git
cd PETM-C-P-U-model
git lfs pull
```

Open the repository directory in MATLAB and run both commands.

```matlab
check_dependencies('plot');
reproduce_fig_s8;
```

The script reads the saved ensemble and writes PDF, SVG, and PNG files to `Output/`. It uses the archived comparison data as supplied. The strip below panel f uses the Tingri age model in Supplementary Table S1 for the onset and body of the carbon isotope excursion (CIE). The “Recovery” segment is schematic and extends beyond the Tingri record. The pink band spans −4 to +5 kyr around CIE onset.

![Six-panel comparison of archived C–P–U simulations with carbon isotope records and uranium isotope inverse-model results](Figure/Fig_S8_final_2000.png)

## Run the model

New simulations require MATLAB and the Statistics and Machine Learning Toolbox for `normcdf` and `norminv`. The driver runs in serial. Plotting and simulation requirements were checked in MATLAB R2025b Update 2.

Use a two-member example to check the installation.

```matlab
check_dependencies('ensemble');
folder = run_ensemble(2, 42);
```

To plot this new calculation, pass its common-grid file explicitly. The figure is saved as `Fig_S8_custom` under the new run folder. The default command still uses the archived 2,000-member ensemble and the stem `Fig_S8_final_2000`.

```matlab
reproduce_fig_s8(fullfile(folder,'CPU_dU_results.mat'),fullfile(folder,'plots'));
```

To generate a full ensemble of 2,000 attempts, use the following command.

```matlab
folder = run_ensemble(2000, 20261229);
```

Each run writes results and sampled parameters to a new directory under `Output/`. For a repeat with the same seed and count, supply a fresh third argument such as `fullfile('Output','repeat_02')`. The driver records the seed, attempted and retained counts, and any failures. The historical random seed is not recorded. New seeded runs generate a new ensemble, while the figures above use the saved `v1.0.0` ensemble.

## Parameters, data, and verification

| Resource | Contents |
| --- | --- |
| [Model parameters](Parameters/model_parameters.csv) and [parameter inventory](Parameters/parameter_inventory.csv) | Parameter values, units, and implementation details |
| [Sampling scheme](Parameters/sampling_scheme.csv) and [archived samples](Parameters/saved_ensemble_samples.csv) | Sampling bounds and member-level inputs and integrated carbon totals |
| [Input data](Data/input/) and [data provenance](Documentation/DATA_PROVENANCE.md) | Carbon isotope records and inverse-model comparison data used by the figure scripts |
| [Archived results](Data/results/) | Common-grid ensemble and raw outputs for 2,000 retained members |
| [Validation](Documentation/VALIDATION.md) and [file checksums](MANIFEST.sha256) | MATLAB checks, an independent Python audit, and archive integrity information |

Run `validate_package` in MATLAB to verify the archived common grid and both sets of dependencies. This check requires the Statistics and Machine Learning Toolbox. For an independent audit, install the packages in [requirements-audit.txt](tools/requirements-audit.txt) and run `python tools/verify_package.py` with Python 3.11 or later. The audit writes `Output/python_validation.json`.

## Cite the model and archived results

Cite the model framework and PETM application above when discussing the model lineage. For the archived simulations, cite [PETM C–P–U Model v1.0.0](https://github.com/Geopandas-xgl/PETM-C-P-U-model/tree/v1.0.0). For the revised figure, also cite the commit used to generate it. Additional scientific sources are listed in [References](Documentation/REFERENCES.md).

## License

Original PETM code uses [MIT](LICENSE.md). The DCESS [pulse solver](Code/InitRel.m) retains its [upstream notice](LICENSE.md#dcess-notice-for-initrelm).

Original study data, simulations and documentation are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). External [comparison data](Documentation/DATA_PROVENANCE.md) retain their own terms, including the Site 690 age model adapted from [Westerhold et al.](https://doi.org/10.1594/PANGAEA.875608) (CC BY 3.0).
