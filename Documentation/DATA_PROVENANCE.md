# Input and result provenance

The plotting CSV files were extracted from the study workbooks and inverse-model output identified below. `source_files.json` records source names and SHA-256 checksums. `MANIFEST.sha256` records repository file checksums.

| Packaged input | Local source | Extraction matching the source plot |
| --- | --- | --- |
| `tingri_carbon.csv` | `Xiong-2023-PETM_1.xlsx`, sheet `C and O isotope` | `age_westerhold` and `dC`, MATLAB table rows `17:end-3`; 80 rows |
| `site690_carbon.csv` | `Site 690.xlsx`, sheet `site 690_Westerhold` | `Age_westerhold` and `d13C`; 1926 rows |
| `inverse_reference.csv` | `recovered_trends.csv` | 378 rows; source column 2 divided by 1000 then shifted by −52.77 kyr; source columns 3–102 and 203–302 retained as two 100-column blocks |

Carbon ages are in kyr relative to CIE onset and carbon isotope values are in ‰. Original missing values remain missing; no smoothing or filtering beyond the original Tingri row selection is introduced. The source plot restricts Site 690 to its displayed age range and removes missing carbon isotope values when drawing that curve.

`inverse_reference.csv` has `age_kyr`, `d238U_q001`…`d238U_q100` (‰), and `log10_fanox_q001`…`log10_fanox_q100` (log10 of fractional seafloor anoxia). Numbered columns retain the source's quantile order without recomputing it. Plotting reproduces the source's 45 nested bands, columns 16/84 boundaries, and column 50 curve; the package does not rerun inverse inference. The unplotted U-inventory quantile block and workbook fields unused by this figure are omitted.

The blue comparison curves use the 378-row extension with 47 Tingri observations and 34 Site 865 observations. The separate Figure 5 inversion uses 47 and 30 observations, respectively, over a shorter time grid. Use the supplied `inverse_reference.csv` for Figure S8.

Both MAT files are unchanged binary copies. `senanal_results.mat` contains `run`, a 1×2000 structure array. `CPU_dU_results.mat` contains `data_sens` and `data_median`; major `data_sens` fields are 1668×2000. The original field `A_total` is the constant nominal 9000 GtC before scaling, not the actual integrated input. The plot recomputes integrated totals from `A_forc`.


Source commit `50942c0` identifies the original code baseline. The public `v1.0.0` tag identifies the archive that includes the MAT results and plotting helpers.

Scientific references are listed in `REFERENCES.md`. The local source names document the origin of the extracted values.
