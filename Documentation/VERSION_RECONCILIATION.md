# Figure S8 version history

The author adopted the archived 2000-member ensemble on 29 December 2026.

The superseded caption stated 1000 Monte Carlo runs and 7890 ± 997 GtC (2 SD). The supplied manuscript reference SVG repeats 7890 ± 997. Current `CPU_sensitivity.m` in the source working tree requests 2000 runs, and both archived result files actually contain 2000 retained members. Historical attempted counts, failure logs, and random streams are not recorded in those files.

Independent integration of the supplied common-grid carbon forcing gives:

| Statistic | GtC |
| --- | ---: |
| Mean integrated member total | 7878.407731 |
| Median integrated member total | 7880.828387 |
| Integral of stored representative `data_median.A_forc` | 7880.894664 |
| Twice sample SD of integrated member totals | 990.339580 |
| Minimum integrated member total | 6745.093868 |
| Maximum integrated member total | 8986.181847 |

The final plotting formula rounds the median of the integrated member totals and twice the sample SD. Its annotation is 7881 ± 990 GtC. The archived figure uses the 2000-member configuration.

The updated SI contains the final figure, a 2000-member caption, and the three sampling ranges in section S4. The pointwise median anoxic fraction peaks at 1.6231% at 132.1 kyr after CIE onset, described as approximately 130 kyr in the revised main text. This configuration is frozen in version v1.0.0.

The black curves in the current plotting helper are pointwise medians. The legacy saved representative curves are a different statistic. The final caption must describe the plotting method that is actually adopted. Reference inverse-model bands remain separate from C–P–U Monte Carlo bands.
