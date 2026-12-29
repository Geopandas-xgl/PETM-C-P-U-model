# Local validation record

Validation was performed on Windows on 29 December 2026. No network upload or remote repository change was performed. The original model directory and manuscript documents were not edited.

## Completed checks

| Check | Result |
| --- | --- |
| Packaged source equations and result binaries | Copied files match recorded source SHA-256 values |
| Initialization values and solver expressions | All original scientific initialization assignments and solver expressions match the source |
| CSV extraction | All selected workbook/CSV values, Tingri row selection, missing values, inverse blocks, and age transformation agree numerically with the local sources |
| Saved ensemble | 2000 retained members; 1668×2000 common-grid fields; finite values; increasing time grid |
| Stored sample records | Member indices, O, carbon isotope composition, and integrated carbon agree with the archived data |
| Reconstructed carbon scaling | Both pulse formulas agree with saved fluxes for all 2000 members to less than 10⁻¹² GtC yr⁻¹ maximum absolute difference |
| Raw-to-common-grid mapping | All output fields checked for members 1, 1000, and 2000 against interpolation of original raw runs |
| MATLAB dependency checks | Plotting and simulation checks passed in R2025b Update 2 |
| New simulation smoke run | 2 of 2 members succeeded with seed 42 |
| Seed reproducibility | A second 2-member seed-42 run produced identical `data_sens` and `data_median` structures |
| Working-directory portability | Dependency check and repeat simulation succeeded from an unrelated temporary working directory |
| Saved-ensemble plotting | PDF, SVG, and 600-dpi PNG successfully exported; six-panel preview inspected without obvious clipping or overlap |
| Entry-point Code Analyzer checks | No analyzer messages for the four new root entry points |

The original core retains analyzer notices about global variables, `eval`, and unused outputs; these were not treated as scientific changes to make during packaging. No syntax failure or runtime failure occurred in the completed smoke/plot runs. MATLAB issued an advisory that vector export may be slow; PDF and SVG export nevertheless completed successfully.

The first sandboxed MATLAB startup failed with a local MathWorks service communication error. The subsequent authorized host MATLAB runs completed the checks above. This was an execution-environment limitation, not a missing package file.

## Numerical summary

Integrated member carbon has mean 7878.407731 GtC, median 7880.828387 GtC, and twice sample SD 990.339580 GtC. Integration of the legacy representative carbon curve is 7880.894664 GtC. The current plot therefore displays 7881 ± 990 (2SD). These values independently agree between MATLAB and Python.

The Python audit used Python 3.13.9, NumPy 2.3.5, SciPy 1.16.3, and pandas 2.3.3. Exact machine-readable results are in `python_validation.json` and `saved_ensemble_audit.json`. MATLAB version, product analysis, and seed/portability status are in `matlab_environment.json`. Local runtime outputs are under `Output/`, excluded from future Git tracking by default.

## Scope and remaining decisions

No new full 2000-member ensemble was run: the supplied historical ensemble was audited and plotted, and the new driver was checked with two repeated 2-member simulations. Dependency and parameter checks do not establish that the historical calibration or every scientific equation is correct. The code behavior notes in `PARAMETERS_AND_METHODS.md` remain preserved for author review.

On 29 December 2026 the author adopted the archived 2000-member results. The supplement and its figure use 7881 ± 990 GtC, with the median of integrated member totals as the center. This supersedes the earlier 1000-run caption. The figure and results are provided as release v1.0.0.

`MANIFEST.sha256` excludes itself, generated `Output/` contents, and the rerunnable `python_validation.json`. The manifest can be checked independently with `tools/verify_package.py`; it is an integrity record, not a publication identifier.
