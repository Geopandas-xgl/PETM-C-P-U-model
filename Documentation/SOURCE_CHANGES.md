# Implementation and provenance

Scientific equations, pulse solver, truncated-normal sampler, ensemble band plotting helper, and text helper were copied without modification. Unchanged copy hashes are recorded in `source_files.json`.

`CPU_initial.m` retains all parameter values, scientific expressions, solver settings, and original output extraction. Its workspace-wide `clear all` and persistent `warning off` commands were removed. Instead the global parameter and working-state structures are reset at entry so serial members do not share stale arrays; an optional second output returns the parameter structure. These are execution bookkeeping changes, not a recalibration.

`CPU_plot.m` is wrapped as a function with explicit root, results file, and output stem. Relative backslash paths are replaced by `fullfile` paths. Workbook reads are replaced by selected CSV columns. Unused color XML, color arrays, and U-inventory reference reads are omitted. Scientific plot values, axis ranges, onset band, and quantile rules are retained. Panel a reports the median of the integrated member totals. The revised layout on `main` uses `add_s8_model_key.m` for the shared legend and `add_s8_stage_strip.m` for the Tingri stratigraphy. `CPU_axes.m` reserves space below panel f. `BorderLine1.m` draws only the edges that the axes and ticks do not already cover. `apply_s8_type.m` sets the axis titles, tick labels, panel letters, legend and stage labels independently on a 1020 × 1460 pixel canvas. The export helper targets a width of 97.5 mm for PDF, SVG, and 600 dpi PNG output. External `tight_subplot` and `ticklabels` calls are replaced by independently written local `CPU_axes` and `CPU_ticklabels` helpers. No File Exchange code is redistributed.

`run_ensemble.m` replaces the original top-level parallel script with a serial, explicitly seeded entry point. It preserves parameter sampling, positive nominal-carbon retention, interpolation to the first retained time grid, and legacy representative selection. It adds per-member parameter records, RNG and environment metadata, failure logs, and output overwrite protection. It does not overwrite the historical saved data, whose original seed is unavailable.

The repository provides `check_dependencies.m` for environment checks, `validate_package.m` for archive checks, and `tools/verify_package.py` for an independent numerical audit.

## Workflow maintenance

The plotting check inspects the selected MAT file for Git LFS pointers and the expected variables. Passing an explicit file selects the custom export name. The Python audit writes its local report under `Output/`. In `CPU_initial.m`, direct field indexing replaces string evaluation when collecting solver outputs. The time selection, solver calls, equations, forcing and sampled ranges are unchanged.
