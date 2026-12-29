# Changes made for local packaging

Scientific equations, pulse solver, truncated-normal sampler, ensemble band plotting helper, border helper, and text helper were copied without modification. Unchanged copy hashes are recorded in `source_files.json`.

`CPU_initial.m` retains all parameter values, scientific expressions, solver settings, and original output extraction. Its workspace-wide `clear all` and persistent `warning off` commands were removed. Instead the global parameter and working-state structures are reset at entry so serial members do not share stale arrays; an optional second output returns the parameter structure. These are execution bookkeeping changes, not a recalibration.

`CPU_plot.m` is wrapped as a function with explicit root, results file, and output stem. Relative backslash paths are replaced by `fullfile` paths. Workbook reads are replaced by selected CSV columns. Unused color XML, color arrays, and U-inventory reference reads are omitted. Scientific plot values, axis ranges, onset band, and quantile rules are retained. The adopted final figure uses the ensemble median of integrated member totals for panel a and adds legends and physical export dimensions. The export helper writes the final 97.5-mm PDF, SVG, and 600-dpi PNG. External `tight_subplot` and `ticklabels` calls are replaced by independently written local `CPU_axes` and `CPU_ticklabels` helpers. No File Exchange code is redistributed.

`run_ensemble.m` replaces the original top-level parallel script with a serial, explicitly seeded entry point. It preserves parameter sampling, positive nominal-carbon retention, interpolation to the first retained time grid, and legacy representative selection. It adds per-member parameter records, RNG and environment metadata, failure logs, and output overwrite protection. It does not overwrite the historical saved data, whose original seed is unavailable.

`check_dependencies.m`, `validate_package.m`, the parameter tables, documentation, and optional Python verifier are new packaging files. Publication typography and scientific equation revisions are outside this preparation step.
