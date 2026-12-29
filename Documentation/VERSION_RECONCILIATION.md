# Archived PETM ensemble

Tag `v1.0.0` archives the 2,000 retained simulations used for Supplementary Figure S8. Historical attempted counts, failure logs, and random streams were not recorded in the result files.

Integrated carbon input on the archived common time grid:

| Statistic | GtC |
| --- | ---: |
| Mean integrated member total | 7878.407731 |
| Median integrated member total | 7880.828387 |
| Integral of stored representative `data_median.A_forc` | 7880.894664 |
| Twice sample SD of integrated member totals | 990.339580 |
| Minimum integrated member total | 6745.093868 |
| Maximum integrated member total | 8986.181847 |

The final plotting formula rounds the median of the integrated member totals and twice the sample SD. Its annotation is 7881 ± 990 GtC. The archived figure uses the 2000-member configuration.

Time is expressed in kyr relative to the onset of the carbon isotope excursion (CIE). The revised figure on `main` uses the same simulations as `v1.0.0`. The lower strip follows Supplementary Table S1. At Tingri, phase c spans 0–3.9 kyr and phases d–g span 3.9–74.3 kyr. The onset–body boundary is at 3.9 kyr on the upper edge of the strip. Its sloping line leaves room for the onset label. The upper limit of the Tingri record is 74.3 kyr in this age model. The strip labels the subsequent interval “Recovery” to illustrate CIE recovery beyond the section. This boundary does not date the onset of global carbon isotope recovery or seafloor reoxygenation. The wider pink band (−4 to +5 kyr) includes uncertainty in the timing of CIE onset.

The pointwise median anoxic seafloor fraction peaks at 1.6231% at 132.1 kyr after CIE onset.

Black curves show pointwise medians. Brown bands show nine nested pointwise percentile intervals from the full range to the 45th–55th percentile interval. Blue curves and bands are comparison results from the uranium isotope inverse model. The saved `data_median` representative curves use a separate legacy statistic documented in the [model methods](PARAMETERS_AND_METHODS.md).
