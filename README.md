# PETM C–P–U Model

[← PETM-Seafloor-Deoxygenation](https://github.com/Geopandas-xgl/PETM-Seafloor-Deoxygenation) · Guide to all five repositories

This MATLAB box model simulates coupled carbon, phosphorus, and uranium cycling during the Paleocene–Eocene Thermal Maximum (PETM). It adapts the framework introduced for Oceanic Anoxic Event 2 by Clarkson et al. (2018) and subsequently applied to the PETM by Clarkson et al. (2021). See the [model methods](Documentation/PARAMETERS_AND_METHODS.md) for the PETM configuration and implementation details. [Clarkson et al. (2018)](https://doi.org/10.1073/pnas.1715278115) · [Clarkson et al. (2021)](https://doi.org/10.1038/s41467-020-20486-5)

## View the results

[Version v1.0.0](https://github.com/Geopandas-xgl/PETM-C-P-U-model/tree/v1.0.0) archives the 2,000 simulations used for Supplementary Figure S8 and the original plot. The `main` branch uses the same simulations for the revised figure shown below. Download the revised figure as a [PNG](Figure/Fig_S8_final_2000.png), [PDF](Figure/Fig_S8_final_2000.pdf), or [SVG](Figure/Fig_S8_final_2000.svg). The saved ensemble gives a median cumulative carbon input of 7,881 GtC, with twice the sample standard deviation equal to 990 GtC. See the [archived ensemble summary](Documentation/VERSION_RECONCILIATION.md) for the time axis, uncertainty bands, and numerical results.

![Six-panel comparison of archived C–P–U simulations with carbon isotope records and uranium isotope inverse-model results](Figure/Fig_S8_final_2000.png)

### Reproduce the figure

Install Git LFS and use MATLAB R2025a or later for PDF, SVG, and PNG export. The two MAT files in `Data/results/` total about 549 MB. A standard GitHub source ZIP may contain Git LFS pointers in place of the MAT files.

```bash
git lfs install
git clone --branch main https://github.com/Geopandas-xgl/PETM-C-P-U-model.git
cd PETM-C-P-U-model
git lfs pull
```

Open MATLAB in the repository directory and run:

```matlab
check_dependencies('plot');
reproduce_fig_s8;
```

The script reads the saved ensemble and writes PDF, SVG, and PNG files to `Output/`. It uses the archived comparison data as supplied. The strip below panel f uses the Tingri age model in Supplementary Table S1 for the onset and body of the carbon isotope excursion (CIE). The “Recovery” segment is schematic and extends beyond the Tingri record. The pink band spans −4 to +5 kyr around CIE onset.

## Run the model

New simulations require MATLAB and the Statistics and Machine Learning Toolbox for `normcdf` and `norminv`. The driver runs in serial. Plotting and simulation requirements were checked in MATLAB R2025b Update 2.

From the repository directory in MATLAB, run a two-member example:

```matlab
check_dependencies('ensemble');
folder = run_ensemble(2, 42);
```

To generate a new 2,000-member ensemble, run:

```matlab
folder = run_ensemble(2000, 20261229);
```

Each run writes results and sampled parameters to a new directory under `Output/`. The driver records the seed, attempted and retained counts, and any failures. The historical random seed is not recorded. New seeded runs generate a new ensemble, while the figures above use the saved `v1.0.0` ensemble.

## Parameters, data, and verification

| Resource | Contents |
| --- | --- |
| [Model parameters](Parameters/model_parameters.csv) and [parameter inventory](Parameters/parameter_inventory.csv) | Parameter values, units, and implementation details |
| [Sampling scheme](Parameters/sampling_scheme.csv) and [archived samples](Parameters/saved_ensemble_samples.csv) | Sampling bounds and member-level inputs and integrated carbon totals |
| [Input data](Data/input/) and [data provenance](Documentation/DATA_PROVENANCE.md) | Carbon isotope records and inverse-model comparison data used by the figure scripts |
| [Archived results](Data/results/) | Common-grid ensemble and raw outputs for 2,000 retained members |
| [Validation](Documentation/VALIDATION.md) and [file checksums](MANIFEST.sha256) | MATLAB checks, an independent Python audit, and archive integrity information |

Run `validate_package` in MATLAB to verify the archived data and model dependencies. For an independent audit, install the packages in [requirements-audit.txt](tools/requirements-audit.txt) and run `python tools/verify_package.py` with Python 3.11 or later.

## Cite the model and archived results

Cite the model framework and PETM application above when discussing the model lineage. For the archived simulations, cite [PETM C–P–U Model v1.0.0](https://github.com/Geopandas-xgl/PETM-C-P-U-model/tree/v1.0.0). For the revised figure, also cite the commit used to generate it. Additional scientific sources are listed in [References](Documentation/REFERENCES.md).
