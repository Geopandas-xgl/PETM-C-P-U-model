# Model and archive validation

The checks below were performed on Windows for the 2,000-member ensemble archived at `v1.0.0`.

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

## Numerical summary

Integrated member carbon has mean 7878.407731 GtC, median 7880.828387 GtC, and twice sample SD 990.339580 GtC. Integration of the legacy representative carbon curve is 7880.894664 GtC. The current plot therefore displays 7881 ± 990 (2SD). These values independently agree between MATLAB and Python.

The Python audit used Python 3.13.9, NumPy 2.3.5, SciPy 1.16.3, and pandas 2.3.3. The archived numerical summary is in `saved_ensemble_audit.json`. Running the Python verifier generates `Documentation/python_validation.json`. MATLAB version, toolbox, and seed-reproducibility details are in `matlab_environment.json`. Git ignores generated files under `Output/`.

## Scope and remaining decisions

No new full 2000-member ensemble was run: the supplied historical ensemble was audited and plotted, and the new driver was checked with two repeated 2-member simulations. Dependency and parameter checks do not establish that the historical calibration or every scientific equation is correct. The code behavior notes in `PARAMETERS_AND_METHODS.md` remain preserved for author review.

Tag `v1.0.0` preserves the original figure and the 2,000 integrated member totals. The revised plotting code on `main` uses the same data.

The revised figure was checked in MATLAB R2025b Update 2 on Windows. The exported SVG matched the supplied SVG byte for byte. In both reference files, the frame, axes, ticks and stage boundaries measure 0.45 pt. The grey legend outline measures 0.40 pt. Axis titles measure 7.99 pt, tick labels 7.71 pt, panel letters 9.09 pt, and legend and stage labels 6.33 pt in the reference PDF. The regenerated PDF contained the same text and plotted data, with small differences in character spacing. The reference layout uses Arial. Font substitution and export settings can affect spacing. The preview PNG was rendered from the reference PDF at 600 dpi.

`MANIFEST.sha256` excludes itself, generated `Output/` contents, and the rerunnable `python_validation.json`. The manifest can be checked independently with `tools/verify_package.py`; it is an integrity record, not a publication identifier.
