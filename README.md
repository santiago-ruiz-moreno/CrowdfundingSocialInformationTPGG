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
