# C–P–U parameterization and methods

The executable parameter source is `Code/CPU_initial.m`; `Code/CPU_equations.m` contains the coupled ODEs. `Parameters/model_parameters.csv` inventories every active `pars` assignment plus solver settings, derived pulse coefficients, and important equation constants. Expressions are retained so that dependencies and derived initial states are visible. Commented alternative calibrations are not active settings. The CSV documents the code and is not a second executable configuration file.

## Monte Carlo sampling

| Parameter | Unit | Lower | Upper | Parent mean | Parent SD |
| --- | --- | ---: | ---: | ---: | ---: |
| `k_A_forc` | dimensionless | 0.75 | 1.00 | 0.875 | 0.0625 |
| `dA_forc` | ‰ | −60 | −11 | −35.5 | 12.25 |
| `O` | PAL | 0.95 | 1.05 | 1.00 | 0.025 |

Each quantity is drawn once per member by separate calls to `rand_normal_2sd`. Bounds are the parent-normal μ±2σ; inverse-CDF sampling truncates the distribution at these bounds. They are neither uniform ranges nor empirical confidence intervals. The actual SD after truncation is smaller than the parent SD. No dependence among the three sampled inputs is specified. Both active carbon pulses share a member's carbon scaling and carbon isotopic composition; `O` stays constant within that member.

`saved_ensemble_samples.csv` contains exact stored `O` and `dA_forc`. Historical `k_A_forc` was not stored explicitly. The column `k_A_forc_reconstructed` is inferred from the saved first-pulse flux at its peak, divided by the corresponding unscaled pulse calculated with `InitRel`. Member indices follow columns in `data_sens` and order in the saved `run` structure. This reconstruction does not recover the original random generator state. Per-member integrated carbon uses trapezoidal integration on the saved common time grid.

## Carbon forcing and numerical settings

The two active pulses have nominal totals 3000 and 6000 GtC before multiplication by `k_A_forc`. Their model names `meth` and `mett` are retained as code identifiers without imposing new interpretations of the carbon sources.

| Setting | First pulse `meth` | Second pulse `mett` |
| --- | ---: | ---: |
| Start relative to CIE onset | −10 kyr | 0 kyr |
| End relative to CIE onset | 70 kyr | 120 kyr |
| `frac` | 0.1 | 0.1 |
| `tfrac` after pulse start | 5 kyr | 20 kyr |
| Background rate | 0 | 0 |

The shape is `A*dt^4*exp(-B*dt)` within the specified window; `InitRel` solves for its coefficients. A nominal 9000 GtC times the scaling coefficient is not identical to finite-window numerical integration. Absolute model time is 0–500000 yr; CIE onset is at 50000 yr, giving saved relative times −50 to 450 kyr. The plot displays −50 to 324 kyr. `ode15s` uses a 300 yr maximum step; original relative and absolute tolerances are not explicitly overridden. Retained individual runs are linearly interpolated to the first retained run's time grid, with no extrapolation.

## Fixed settings

The CSV includes C fluxes (mol C yr⁻¹), P fluxes (mol P yr⁻¹), U fluxes (mol U yr⁻¹), isotope values (‰), initial inventories (mol), C/P ratios, and dimensionless response factors. Initial C/P/U inventories are 3.2×10¹⁸, 3.1×10¹⁵, and 1.85×10¹³ mol, respectively. Organic C/P ratios are 1000 under anoxic and 250 under oxic conditions; anoxia response sharpness is 12 and nutrient utilization is 0.5. Dynamic anoxia is calculated as a logistic function of relative phosphorus and `O`.

`k_A=4` multiplies the natural logarithm of relative atmospheric carbon in `DT`. It should not be relabeled as 4 K per CO₂ doubling. `f_T=exp(0.09*DT)`. The U normalization `pars.f_anox=0.003` is distinct from the dynamically calculated anoxic fraction. Saved `workingstate.f_anox` is already in percent; inverse-model reference anoxia is stored as log10(fraction) and is converted to percent for plotting.

## Source behavior preserved for scientific review

This package preserves the model equations; it does not silently repair their scientific formulation. In particular:

- The legacy `lip` branch is calculated but excluded from `A_forc=meth.rate+mett.rate`. Its `MHM` construction uses `mett.B`. Its legacy total has unresolved physical units; these settings are identified as inactive in the CSV.
- `k_mopb` is assigned but the active organic-P burial expression uses `k_mocb` and the C/P ratios. `k_lip` and `dA_lip` are not used in the active equations.
- `uhydr` contributes to the U-isotope equation but is omitted from `dy(3)`, the U-inventory equation. This is a preserved source-code feature requiring author assessment before any scientific change.
- Original `data_median` selection minimizes the distance between the summed member series and the median of those sums, separately for each output variable. This is different from pointwise ensemble medians used by the current plotting helper.

These notes distinguish what the code does from what the manuscript might intend. Any equation change should create a separately validated simulation version and should not be folded into packaging edits.
