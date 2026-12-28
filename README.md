# Replication package: social information and provision failure in a multi-good TPGG

**Paper:** *Exploratory evidence on the effects of social information after provision failure in a multi-good threshold public goods game*

**Authors:** J. Santiago Ruiz M., Sri Harikrishnan, Jorão Gomes Jr., and Verena Dorner
Vienna University of Economics and Business

## Repository contents

- `experimentaldata_digitalwordbehavior.xlsx` — full analysis sample: 102 participants, 10 rounds, 1,020 participant-round observations across five sessions.
- `data_complete_52_participants.dta` — complete-case sensitivity sample: 52 participants, 10 rounds, 520 observations.
- `code.do` — one self-contained Stata do-file for data preparation, regressions, tables, and Figure 1.

## Requirements

- Stata 18 (the version used for the validation run).
- Stata's Excel import support.
- The user-written `esttab` package. If it is not installed, run `ssc install esttab` in Stata.

## Running the replication

1. Clone or download this repository.
2. Open Stata and change to the repository root directory.
3. Run:

```stata
do code.do
```

The script uses relative paths and does not require a user-specific working directory. It must be run from the repository root so that it can find the two data files.

## Outputs

The script creates the following files under `output/`:

| Output | Paper result |
|---|---|
| `tables/02_Table1_Round2_Main.tex` | Table 1: main round-2 regressions, full sample |
| `tables/02_Table1_Round2_Subset52.tex` | Main round-2 regressions, 52-participant sensitivity sample |
| `tables/06_Table1_AllRounds_Mixed.tex` | Appendix: rounds 2–9 mixed-effects models |
| `tables/07_Table_Round2_Demographics.tex` | Appendix: round-2 model with demographic controls |
| `tables/04_Table2_PerGood_Round2.tex` | Appendix: per-public-good round-2 regressions |
| `tables/04_Table2_PerGood_Round2_Subset52.tex` | Per-public-good regressions, 52-participant sensitivity sample |
| `figures/Mtc_noprovision.png` | Figure 1: mean relative contributions after previous-round provision failure |
| `logs/replication.log` | Stata log from the replication run |

Generated outputs are intentionally excluded from version control through `.gitignore`.

## Data Dictionary

Restored from the previous README and updated to match the current Excel file. The table lists all 59 columns in `experimentaldata_digitalwordbehavior.xlsx` (1,020 rows). Names, types, and examples were checked against the workbook; descriptions are retained from the previous dictionary.

| Excel variable | Data type | Example value | Description |
|---|---|---|---|
| `participant_code` | object | `05ahm41o` | Unique participant identifier |
| `group_id` | int64 | `2` | Experimental group number |
| `participant_treatment` | object | `4G_EE_NC` | Two treatments possible: `4G_EE_NC_OB` indicates participants shown social information; `4G_EE_NC` is baseline |
| `session_code` | object | `gqq8pvvj` | Session identifier |
| `round` | int64 | `1` | Round number |
| `render_order` | int64 | `1` | Order in which the four public accounts were displayed |
| `priv_acc_contrib` | int64 | `44` | Contribution to private account |
| `pub_sq_contrib` | int64 | `44` | Contribution to public square account |
| `pub_diam_contrib` | int64 | `44` | Contribution to public diamond account |
| `pub_rect_contrib` | int64 | `44` | Contribution to public rectangle account |
| `pub_trap_contrib` | int64 | `44` | Contribution to public trapezoid account |
| `twice_priv_acc_contrib` | int64 | `88` | Twice the private account contribution |
| `total_contrib` | int64 | `0` | Total contribution in the round |
| `round_payoff` | int64 | `252` | Payoff earned in the round |
| `count_contrib_sq` | int64 | `11` | Number of people outside the group contributing to the public square |
| `count_contrib_diam` | int64 | `13` | Number of people outside the group contributing to the public diamond |
| `count_contrib_rect` | int64 | `15` | Number of people outside the group contributing to the public rectangle |
| `count_contrib_trap` | int64 | `12` | Number of people outside the group contributing to the public trapezoid |
| `group_priv_acc_contrib` | int64 | `384` | Group-level private account contributions |
| `group_pub_sq_contrib` | int64 | `124` | Group-level public square contributions |
| `group_pub_diam_contrib` | int64 | `134` | Group-level public diamond contributions |
| `group_pub_rect_contrib` | int64 | `129` | Group-level public rectangle contributions |
| `group_pub_trap_contrib` | int64 | `109` | Group-level public trapezoid contributions |
| `bonus_sq_valid` | int64 | `0` | Whether the threshold was reached for the public square |
| `bonus_diam_valid` | int64 | `1` | Whether the threshold was reached for the public diamond |
| `bonus_rect_valid` | int64 | `0` | Whether the threshold was reached for the public rectangle |
| `bonus_trap_valid` | int64 | `0` | Whether the threshold was reached for the public trapezoid |
| `participants_in_session` | int64 | `24` | Number of participants in the session |
| `total_bonus` | int64 | `1` | Total bonus earned in the round |
| `group_id_session` | object | `gqq8pvvj2` | Group-session identifier |
| `total_contribution` | int64 | `176` | Total contributions in the round |
| `free_rider` | int64 | `0` | Indicator for free-riding |
| `full_contributor` | int64 | `0` | Indicator for contributing to all public goods |
| `total_contributions_no_diamond` | int64 | `132` | Total contributions excluding diamond |
| `coord_last_period` | float64 | `1.0` | Coordination indicator from last period |
| `gender` | object | `Female` | Self-reported gender |
| `age` | object | `18 - 30` | Self-reported age range |
| `profession` | object | `University Student` | Self-reported profession |
| `income` | object | `500 - 1000 euros` | Self-reported monthly income range |
| `prosoc_help` | object | `Disagree` | Prosociality: agreement with helping others |
| `prosoc_enjoy` | object | `Strongly disagree` | Prosociality: agreement with enjoying helping others |
| `prosoc_give_time` | object | `Strongly disagree` | Prosociality: agreement with giving time to others |
| `prosoc_share` | object | `Disagree` | Prosociality: agreement with sharing resources |
| `prosoc_feel_good` | object | `Strongly disagree` | Prosociality: agreement with feeling good about helping |
| `wasteful_square` | int64 | `124` | Contributions exceeding the threshold in the public square |
| `wasteful_diamond` | int64 | `134` | Contributions exceeding the threshold in the public diamond |
| `wasteful_rectangle` | int64 | `129` | Contributions exceeding the threshold in the public rectangle |
| `wasteful_trapezoid` | int64 | `109` | Contributions exceeding the threshold in the public trapezoid |
| `wasteful_contributions` | int64 | `496` | Total wasteful contributions |
| `top_square` | int64 | `0` | Indicator: public square received highest contributions |
| `top_diamond` | int64 | `0` | Indicator: public diamond received highest contributions |
| `top_rectangle` | int64 | `1` | Indicator: public rectangle received highest contributions |
| `top_trapezoid` | int64 | `0` | Indicator: public trapezoid received highest contributions |
| `last_square` | int64 | `1` | Indicator: public square received lowest contributions |
| `last_diamond` | int64 | `0` | Indicator: public diamond received lowest contributions |
| `last_rectangle` | int64 | `0` | Indicator: public rectangle received lowest contributions |
| `last_trapezoid` | int64 | `0` | Indicator: public trapezoid received lowest contributions |
| `provision_rate` | int64 | `1` | Indicator for whether a good was provided |
| `display_error_var` | int64 | `0` | Internal variable for error checking |

## Analysis definitions

- `ptreat`: 0 = Control (`4G_EE_NC`); 1 = Treatment (`4G_EE_NC_OB`).
- `total_contribution_percentage`: total public-good contribution divided by the 220-token endowment.
- `NoProvision(t-1)`: an indicator equal to 1 when the group reached no threshold in the previous round. The script constructs it from the lagged threshold outcome and verifies the sample structure.
- `num_thresholds`: number of public goods for which the group reached the threshold.
- Per-good social-information controls are previous-round outside-group contributor counts normalized by the number of participants in the session.

## Validation

The included `code.do` was executed with Stata 18. It completed without a do-file error, generated all listed tables and Figure 1, and the numerical coefficients, standard errors, and observation counts in the six regression tables matched the paper's existing table fragments.

## Citation

Ruiz M., J. S., Harikrishnan, S., Gomes Jr., J., & Dorner, V. *Exploratory evidence on the effects of social information after provision failure in a multi-good threshold public goods game*. Economics Letters.

## Contact

johan.santiago.ruiz.moreno@wu.ac.at

## License

This repository is licensed under the MIT License.
