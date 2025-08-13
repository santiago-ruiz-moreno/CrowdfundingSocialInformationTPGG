# Providing Social Information on Crowdfunding: Evidence From A Threshold Public Good Experiment

**Authors:**  
J. Santiago Ruiz M., Sri Harikrishnan, Jorão Gomes Jr., Verena Dorner  
Vienna University of Economics and Business, Welthandelspl. 1, 1020, Vienna, Austria

---

## Abstract
Digital crowdfunding enables individuals to publicly fund creative or social projects, often providing social information such as the number of people funding a given project. To investigate how such social information shapes contribution behavior in this setting, we designed a laboratory experiment based on a Threshold Public Goods Game with multiple public goods, capturing key features of the crowdfunding environment.

We show that:
- Social information increases contributions only when participants did not fund at least one public good in the previous round.  
- It reduces free-riding on public goods that stand out.  
- It promotes more frequent reallocation of contributions across public goods.  

These results suggest that crowdfunding platforms can improve cooperative behavior by strategically deploying social information in response to funding shortfalls.

---

## Repository Contents
- `data_electronicwordbehavior_13112024.xlsx` — Experimental dataset.  
- `electronicwordbehavior_code.do` — Stata code for data analysis and replication of results.  

---

## Experiment Overview
- **Design:** Threshold Public Goods Game with multiple simultaneous public goods.
- **Treatment:** Presence vs. absence of social information about funding activity.
- **Key Measures:** Contribution amounts, reallocation frequency, and free-riding behavior.
- **Objective:** Examine how targeted social information affects cooperation in crowdfunding-like environments.

---

## Requirements

You will need:
- Stata (version 16 or higher recommended)
- Excel reader (e.g., Microsoft Excel, LibreOffice Calc, or built-in OS tools)
- Stata `import excel` capability (see: https://www.stata.com/manuals/dimportexcel.pdf)

---

## Running the Code

1. Download or clone this repository:
   ```bash
   git clone https://github.com/yourusername/crowdfunding-socialinfo.git
   cd crowdfunding-socialinfo
   ```

2. Open Stata and set the working directory:
   ```stata
   cd "path/to/repo"
   ```

3. Run the `.do` file:
   ```stata
   do electronicwordbehavior_code.do
   ```

The code will:
- Load the experimental data from `data_electronicwordbehavior_13112024.xlsx`
- Process and clean the data
- Reproduce the main tables and figures from the paper

---
## Data Dictionary

| Variable Name | Data Type | Example Value | Description |
|---------------|-----------|---------------|-------------|
| participant.code | object | 05ahm41o | Unique participant identifier |
| group_id | int64 | 2 | Experimental group number |
| participant.treatment | object | 4G_EE_NC | Two treatments possible: `4G_EE_NC_OB` indicates participants shown social information; `4G_EE_NC` is baseline |
| session.code | object | gqq8pvvj | Session identifier |
| round | int64 | 1 | Round number |
| render_order | int64 | 1 | Order in which the four public accounts were displayed |
| priv_acc_contrib | int64 | 44 | Contribution to private account |
| pub_sq_contrib | int64 | 44 | Contribution to public square account |
| pub_diam_contrib | int64 | 44 | Contribution to public diamond account |
| pub_rect_contrib | int64 | 44 | Contribution to public rectangle account |
| pub_trap_contrib | int64 | 44 | Contribution to public trapezoid account |
| twice_priv_acc_contrib | int64 | 88 | Twice the private account contribution |
| total_contrib | int64 | 0 | Total contribution in the round |
| round_payoff | int64 | 252 | Payoff earned in the round |
| count_contrib_sq | int64 | 11 | Number of people outside the group contributing to the public square |
| count_contrib_diam | int64 | 13 | Number of people outside the group contributing to the public diamond |
| count_contrib_rect | int64 | 15 | Number of people outside the group contributing to the public rectangle |
| count_contrib_trap | int64 | 12 | Number of people outside the group contributing to the public trapezoid |
| group_priv_acc_contrib | int64 | 384 | Group-level private account contributions |
| group_pub_sq_contrib | int64 | 124 | Group-level public square contributions |
| group_pub_diam_contrib | int64 | 134 | Group-level public diamond contributions |
| group_pub_rect_contrib | int64 | 129 | Group-level public rectangle contributions |
| group_pub_trap_contrib | int64 | 109 | Group-level public trapezoid contributions |
| bonus_sq_valid | int64 | 0 | Whether the threshold was reached for the public square |
| bonus_diam_valid | int64 | 1 | Whether the threshold was reached for the public diamond |
| bonus_rect_valid | int64 | 0 | Whether the threshold was reached for the public rectangle |
| bonus_trap_valid | int64 | 0 | Whether the threshold was reached for the public trapezoid |
| participants_in_session | int64 | 24 | Number of participants in the session |
| total_bonus | int64 | 1 | Total bonus earned in the round |
| group_id_session | object | gqq8pvvj2 | Group-session identifier |
| total_contribution | int64 | 176 | Total contributions in the round |
| free_rider | int64 | 0 | Indicator for free-riding |
| full_contributor | int64 | 0 | Indicator for contributing to all public goods |
| total_contributions_no_diamond | int64 | 132 | Total contributions excluding diamond |
| coord_last_period | float64 | 1.0 | Coordination indicator from last period |
| post_survey.1.player.gender | object | Female | Self-reported gender |
| post_survey.1.player.age | object | 18 - 30 | Self-reported age range |
| post_survey.1.player.profession | object | University Student | Self-reported profession |
| post_survey.1.player.monthly_income | object | 500 - 1000 euros | Self-reported monthly income range |
| post_survey.1.player.prosocial_help | object | Disagree | Prosociality: agreement with helping others |
| post_survey.1.player.prosocial_enjoy | object | Strongly disagree | Prosociality: agreement with enjoying helping others |
| post_survey.1.player.prosocial_give_time | object | Strongly disagree | Prosociality: agreement with giving time to others |
| post_survey.1.player.prosocial_share_resources | object | Disagree | Prosociality: agreement with sharing resources |
| post_survey.1.player.prosocial_feel_good | object | Strongly disagree | Prosociality: agreement with feeling good about helping |
| wasteful_square | int64 | 124 | Contributions exceeding the threshold in the public square |
| wasteful_diamond | int64 | 134 | Contributions exceeding the threshold in the public diamond |
| wasteful_rectangle | int64 | 129 | Contributions exceeding the threshold in the public rectangle |
| wasteful_trapezoid | int64 | 109 | Contributions exceeding the threshold in the public trapezoid |
| wasteful_contributions | int64 | 496 | Total wasteful contributions |
| top_square | int64 | 0 | Indicator: public square received highest contributions |
| top_diamond | int64 | 0 | Indicator: public diamond received highest contributions |
| top_rectangle | int64 | 1 | Indicator: public rectangle received highest contributions |
| top_trapezoid | int64 | 0 | Indicator: public trapezoid received highest contributions |
| last_square | int64 | 1 | Indicator: public square received lowest contributions |
| last_diamond | int64 | 0 | Indicator: public diamond received lowest contributions |
| last_rectangle | int64 | 0 | Indicator: public rectangle received lowest contributions |
| last_trapezoid | int64 | 0 | Indicator: public trapezoid received lowest contributions |
| provision_rate | int64 | 1 | Indicator for whether a good was provided |
| display_error_var | int64 | 0 | Internal variable for error checking |


---

## License

This repository is licensed under the MIT License.

---

## Citation

If you use this code or dataset, please cite:

Ruiz M., J.S., Harikrishnan, S., Gomes Jr., J., Dorner, V. (2024).  
Providing Social Information on Crowdfunding: Evidence From A Threshold Public Good Experiment.  
Vienna University of Economics and Business.

---

## Contact

For questions or collaborations:  
johan.santiago.ruiz.moreno@wu.ac.at
