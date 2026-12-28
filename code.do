* ============================================================================
* Replication code for:
* Exploratory evidence on the effects of social information after provision
* failure in a multi-good threshold public goods game
*
* Run from the repository root with: do code.do
* Outputs are written to output/tables, output/figures, and output/logs.
* Requires Stata 18 and the user-written esttab package.
* ============================================================================

clear all
set more off
set varabbrev off
version 18.0
set seed 339487731
graph set window fontface "Times New Roman"

* Check that the script is being run from the repository root.
capture confirm file "experimentaldata_digitalwordbehavior.xlsx"
if _rc {
    display as error "Run this do-file from the repository root."
    exit 198
}
capture confirm file "data_complete_52_participants.dta"
if _rc {
    display as error "The 52-participant dataset is missing."
    exit 198
}

capture mkdir "output"
capture mkdir "output/tables"
capture mkdir "output/figures"
capture mkdir "output/logs"
capture log close
log using "output/logs/replication.log", replace text

* ============================================================================
* SECTION 1: DATA LOADERS AND COMMON VARIABLES
* ============================================================================

capture program drop make_common_vars
program define make_common_vars
    * Overall outcomes.
    capture drop total_contribution_percentage
    capture drop free_rider_var
    capture drop full_contributor_var
    capture drop num_thresholds
    gen total_contribution_percentage = total_contribution / 220
    gen free_rider_var = (total_contribution == 0)
    gen full_contributor_var = (total_contribution == 220)
    gen num_thresholds = bonus_sq_valid + bonus_diam_valid + bonus_rect_valid + bonus_trap_valid

    * NoProvision(t-1): no threshold was reached in the previous round.
    * This is equivalent to coord_last_period == 0 for rounds 2-10.
    capture drop coord_current
    capture drop no_provision_t1
    gen coord_current = (total_bonus > 0)
    bysort pcode: gen no_provision_t1 = (coord_current[_n-1] == 0) if _n > 1
    replace no_provision_t1 = 0 if no_provision_t1 == .

    * Contributions to each public good.
    capture drop contpublic_diamond_percentage
    capture drop contpublic_square_percentage
    capture drop contpublic_rectangle_percentage
    capture drop contpublic_trapezoid_percentage
    gen contpublic_diamond_percentage = pub_diam_contrib / 220
    gen contpublic_square_percentage = pub_sq_contrib / 220
    gen contpublic_rectangle_percentage = pub_rect_contrib / 220
    gen contpublic_trapezoid_percentage = pub_trap_contrib / 220

    * Previous-round, session-normalized outside-group social information.
    capture drop count_diamond_t1
    capture drop count_square_t1
    capture drop count_rectangle_t1
    capture drop count_trapezoid_t1
    bysort pcode: gen count_diamond_t1 = count_contrib_diam[_n-1] / participants_in_session[_n-1] if _n > 1
    bysort pcode: gen count_square_t1 = count_contrib_sq[_n-1] / participants_in_session[_n-1] if _n > 1
    bysort pcode: gen count_rectangle_t1 = count_contrib_rect[_n-1] / participants_in_session[_n-1] if _n > 1
    bysort pcode: gen count_trapezoid_t1 = count_contrib_trap[_n-1] / participants_in_session[_n-1] if _n > 1

    capture drop nrounds
    bysort pcode: gen nrounds = _N
end

capture program drop load_full_data
program define load_full_data
    import excel "experimentaldata_digitalwordbehavior.xlsx", firstrow clear
    rename participant_code participant_id
    rename participant_treatment treatment_id
    rename session_code session_id
    rename group_id_session group_session_id_str

    capture drop pcode
    encode participant_id, gen(pcode)
    gen byte ptreat = (treatment_id == "4G_EE_NC_OB") if !missing(treatment_id)
    label define treat_lbl 0 "Control" 1 "Treatment", replace
    label values ptreat treat_lbl
    encode session_id, gen(scode)
    encode group_session_id_str, gen(group_session_id)
    sort pcode round
    make_common_vars

    count
    assert r(N) == 1020
    isid pcode round
    display "Full sample loaded: 102 participants, 1,020 observations."
end

capture program drop load_subset_data
program define load_subset_data
    use "data_complete_52_participants.dta", clear
    rename participantcode participant_id
    rename participanttreatment treatment_id
    rename sessioncode session_id
    rename group_id_session group_session_id_str
    rename post_survey1playergender gender
    rename post_survey1playerage age
    rename post_survey1playermonthly_inc income

    capture drop pcode
    capture drop ptreat
    capture drop scode
    capture drop group_session_id
    encode participant_id, gen(pcode)
    gen byte ptreat = (treatment_id == "4G_EE_NC_OB") if !missing(treatment_id)
    label define treat_lbl 0 "Control" 1 "Treatment", replace
    label values ptreat treat_lbl
    encode session_id, gen(scode)
    encode group_session_id_str, gen(group_session_id)
    sort pcode round
    make_common_vars

    count
    assert r(N) == 520
    isid pcode round
    display "Complete-case sample loaded: 52 participants, 520 observations."
end

* ============================================================================
* SECTION 2: MAIN ROUND-2 REGRESSIONS (PAPER TABLE 1)
* ============================================================================

load_full_data
keep if round == 2
count
assert r(N) == 102

regress total_contribution_percentage ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store main_c1
logit full_contributor_var ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store main_c2
logit free_rider_var ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store main_c3
ologit num_thresholds ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store main_c4

esttab main_c1 main_c2 main_c3 main_c4 using "output/tables/02_Table1_Round2_Main.tex", replace nonumbers eqlabels(none) nogaps ///
    b(%9.2f) se(%9.2f) star(* 0.1 ** 0.05 *** 0.01) noomitted nobaselevels ///
    mtitles("\shortstack{(1)\\Pct\\Contributions}" "\shortstack{(2)\\ \textit{Full}\\ \textit{Contributor}}" "\shortstack{(3)\\ \textit{Free}\\ \textit{Rider}}" "\shortstack{(4)\\Num\\Thresholds}") ///
    rename("1.ptreat" "Treatment" "1.no_provision_t1" "NoProvision(t-1)" ///
           "1.ptreat#1.no_provision_t1" "Treat x NoProvision" "_cons" "Constant") ///
    stats(N, fmt(%9.0f) labels("Observations")) ///
    addnotes("(1) OLS; (2)-(3) logit; (4) ordered logit." "Robust (HC1) standard errors.")

display "Written: output/tables/02_Table1_Round2_Main.tex"

* Complete-case sensitivity table.
clear
load_subset_data
keep if round == 2
count
assert r(N) == 52

regress total_contribution_percentage ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store sub_c1
logit full_contributor_var ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store sub_c2
logit free_rider_var ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store sub_c3
ologit num_thresholds ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store sub_c4

esttab sub_c1 sub_c2 sub_c3 sub_c4 using "output/tables/02_Table1_Round2_Subset52.tex", replace nonumbers eqlabels(none) nogaps ///
    b(%9.2f) se(%9.2f) star(* 0.1 ** 0.05 *** 0.01) noomitted nobaselevels ///
    mtitles("\shortstack{(1)\\Pct\\Contributions}" "\shortstack{(2)\\ \textit{Full}\\ \textit{Contributor}}" "\shortstack{(3)\\ \textit{Free}\\ \textit{Rider}}" "\shortstack{(4)\\Num\\Thresholds}") ///
    rename("1.ptreat" "Treatment" "1.no_provision_t1" "NoProvision(t-1)" ///
           "1.ptreat#1.no_provision_t1" "Treat x NoProvision" "_cons" "Constant") ///
    stats(N, fmt(%9.0f) labels("Observations")) ///
    addnotes("All 10 rounds; unaffected by computing bugs." "(1) OLS; (2)-(3) logit; (4) ordered logit." "Robust (HC1) standard errors.")

display "Written: output/tables/02_Table1_Round2_Subset52.tex"

* ============================================================================
* SECTION 3: ALL POST-TREATMENT ROUNDS (APPENDIX TABLE)
* ============================================================================

clear
load_full_data
keep if round >= 2 & round <= 9
count
assert r(N) == 816

mixed total_contribution_percentage ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 round, vce(robust) || group_session_id:
est store mixed_c1
melogit full_contributor_var ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 round, vce(robust) || group_session_id:
est store mixed_c2
melogit free_rider_var ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 round, vce(robust) || group_session_id:
est store mixed_c3
mixed num_thresholds ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 round, vce(robust) || group_session_id:
est store mixed_c4

esttab mixed_c1 mixed_c2 mixed_c3 mixed_c4 using "output/tables/06_Table1_AllRounds_Mixed.tex", replace nonumbers eqlabels(none) keep(main:) nogaps ///
    b(%9.2f) se(%9.2f) star(* 0.1 ** 0.05 *** 0.01) noomitted nobaselevels ///
    mtitles("\shortstack{(1)\\Pct\\Contributions}" "\shortstack{(2)\\ \textit{Full}\\ \textit{Contributor}}" "\shortstack{(3)\\ \textit{Free}\\ \textit{Rider}}" "\shortstack{(4)\\Num\\Thresholds}") ///
    rename("1.ptreat" "Treatment" "1.no_provision_t1" "NoProvision(t-1)" ///
           "1.ptreat#1.no_provision_t1" "Treat x NoProvision" "_cons" "Constant" "round" "Round") ///
    stats(N, fmt(%9.0f) labels("Observations")) ///
    addnotes("Group-session random intercept; robust standard errors." "Round included as a linear control.")

display "Written: output/tables/06_Table1_AllRounds_Mixed.tex"

* ============================================================================
* SECTION 4: DEMOGRAPHIC CONTROLS (APPENDIX TABLE)
* ============================================================================

clear
load_full_data
gen byte male = (gender == "Male") if inlist(gender, "Male", "Female")
capture drop age_group
capture drop income_group
encode age, gen(age_group)
encode income, gen(income_group)
keep if round == 2

regress total_contribution_percentage ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1, vce(robust)
est store demo_c1
regress total_contribution_percentage ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 male age_group income_group, vce(robust)
est store demo_c2

esttab demo_c1 demo_c2 using "output/tables/07_Table_Round2_Demographics.tex", replace nonumbers eqlabels(none) nogaps ///
    b(%9.2f) se(%9.2f) star(* 0.1 ** 0.05 *** 0.01) noomitted nobaselevels ///
    mtitles("\shortstack{(1)\\Baseline}" "\shortstack{(2)\\ + Demographics}") ///
    rename("1.ptreat" "Treatment" "1.no_provision_t1" "NoProvision(t-1)" ///
           "1.ptreat#1.no_provision_t1" "Treat x NoProvision" "_cons" "Constant" ///
           "male" "Male" "age_group" "Age group" "income_group" "Income group") ///
    stats(N, fmt(%9.0f) labels("Observations")) ///
    addnotes("(1) Baseline; (2) adds Male, Age group, Income group." "Robust (HC1) standard errors.")

display "Written: output/tables/07_Table_Round2_Demographics.tex"

* ============================================================================
* SECTION 5: PER-PUBLIC-GOOD REGRESSIONS (APPENDIX TABLES)
* ============================================================================

clear
load_full_data
keep if round == 2

foreach account in diamond square rectangle trapezoid {
    if "`account'" == "diamond" local pubvar pub_diam_contrib
    if "`account'" == "square" local pubvar pub_sq_contrib
    if "`account'" == "rectangle" local pubvar pub_rect_contrib
    if "`account'" == "trapezoid" local pubvar pub_trap_contrib

    gen n_social_inf_t1 = count_`account'_t1
    gen treat_x_n_social_inf = ptreat * n_social_inf_t1

    regress contpublic_`account'_percentage ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 n_social_inf_t1 treat_x_n_social_inf, vce(robust)
    est store pg_`account'_pct
    gen fr_`account' = (`pubvar' == 0)
    logit fr_`account' ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 n_social_inf_t1 treat_x_n_social_inf, vce(robust)
    est store pg_`account'_fr
    drop fr_`account' n_social_inf_t1 treat_x_n_social_inf
}

esttab pg_diamond_pct pg_diamond_fr pg_square_pct pg_square_fr pg_rectangle_pct pg_rectangle_fr pg_trapezoid_pct pg_trapezoid_fr using "output/tables/04_Table2_PerGood_Round2.tex", replace nonumbers eqlabels(none) nogaps ///
    b(%9.2f) se(%9.2f) star(* 0.1 ** 0.05 *** 0.01) noomitted nobaselevels ///
    mtitles("\shortstack{(1)\\Diamond}" "\shortstack{(2)\\Diamond\\FR}" "\shortstack{(3)\\Square}" "\shortstack{(4)\\Square\\FR}" "\shortstack{(5)\\Rectangle}" "\shortstack{(6)\\Rectangle\\FR}" "\shortstack{(7)\\Trapezoid}" "\shortstack{(8)\\Trapezoid\\FR}") ///
    rename("1.ptreat" "Treatment" "1.no_provision_t1" "NoProvision(t-1)" ///
           "1.ptreat#1.no_provision_t1" "Treat x NoProvision" "_cons" "Constant" ///
           "n_social_inf_t1" "N.Social.Inf (t-1)" "treat_x_n_social_inf" "Treat x N.Social.Inf") ///
    stats(N, fmt(%9.0f) labels("Observations")) ///
    addnotes("OLS for percentage contributions and logit for free-riding; robust standard errors." "N.Social.Inf (t-1): session-normalized outside-group contributors to each account.")

display "Written: output/tables/04_Table2_PerGood_Round2.tex"

clear
load_subset_data
keep if round == 2

foreach account in diamond square rectangle trapezoid {
    if "`account'" == "diamond" local pubvar pub_diam_contrib
    if "`account'" == "square" local pubvar pub_sq_contrib
    if "`account'" == "rectangle" local pubvar pub_rect_contrib
    if "`account'" == "trapezoid" local pubvar pub_trap_contrib

    gen n_social_inf_t1 = count_`account'_t1
    gen treat_x_n_social_inf = ptreat * n_social_inf_t1

    regress contpublic_`account'_percentage ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 n_social_inf_t1 treat_x_n_social_inf, vce(robust)
    est store spg_`account'_pct
    gen fr_`account' = (`pubvar' == 0)
    logit fr_`account' ib0.ptreat i.no_provision_t1 ib0.ptreat#i.no_provision_t1 n_social_inf_t1 treat_x_n_social_inf, vce(robust)
    est store spg_`account'_fr
    drop fr_`account' n_social_inf_t1 treat_x_n_social_inf
}

esttab spg_diamond_pct spg_diamond_fr spg_square_pct spg_square_fr spg_rectangle_pct spg_rectangle_fr spg_trapezoid_pct spg_trapezoid_fr using "output/tables/04_Table2_PerGood_Round2_Subset52.tex", replace nonumbers eqlabels(none) nogaps ///
    b(%9.2f) se(%9.2f) star(* 0.1 ** 0.05 *** 0.01) noomitted nobaselevels ///
    mtitles("\shortstack{(1)\\Diamond}" "\shortstack{(2)\\Diamond\\FR}" "\shortstack{(3)\\Square}" "\shortstack{(4)\\Square\\FR}" "\shortstack{(5)\\Rectangle}" "\shortstack{(6)\\Rectangle\\FR}" "\shortstack{(7)\\Trapezoid}" "\shortstack{(8)\\Trapezoid\\FR}") ///
    rename("1.ptreat" "Treatment" "1.no_provision_t1" "NoProvision(t-1)" ///
           "1.ptreat#1.no_provision_t1" "Treat x NoProvision" "_cons" "Constant" ///
           "n_social_inf_t1" "N.Social.Inf (t-1)" "treat_x_n_social_inf" "Treat x N.Social.Inf") ///
    stats(N, fmt(%9.0f) labels("Observations")) ///
    addnotes("OLS for percentage contributions and logit for free-riding; robust standard errors." "N.Social.Inf (t-1): session-normalized outside-group contributors to each account." "Diamond FR logit: Treat x NoProvision omitted (perfect prediction/collinearity); 5 obs dropped, N=47.")

display "Written: output/tables/04_Table2_PerGood_Round2_Subset52.tex"

* ============================================================================
* SECTION 6: FIGURE 1 - MEAN CONTRIBUTIONS AFTER PROVISION FAILURE
* ============================================================================

clear
load_full_data
preserve
    keep if coord_last_period == 0 & round >= 2 & round <= 10
    collapse (mean) mean_contrib = total_contribution_percentage ///
             (sd) sd_contrib = total_contribution_percentage, by(round ptreat)
    gen lower_bound = max(0, mean_contrib - sd_contrib)
    gen upper_bound = mean_contrib + sd_contrib

    twoway ///
        (rarea lower_bound upper_bound round if ptreat == 0, color(blue%20)) ///
        (line mean_contrib round if ptreat == 0, lcolor(blue) lwidth(medium) lpattern(solid)) ///
        (rarea lower_bound upper_bound round if ptreat == 1, color(red%20)) ///
        (line mean_contrib round if ptreat == 1, lcolor(red) lwidth(medium) lpattern(dash)), ///
        title("Mean % Contribution (No Provision (t-1))") ///
        xlabel(2(1)10, labsize(medium)) ylabel(0(.2)1, labsize(medium) angle(0)) ///
        xtitle("Round") ytitle("Mean % Contribution") ///
        legend(order(4 "Treatment" 2 "Control") cols(1) pos(3) ring(0)) ///
        graphregion(margin(10 10 10 10))
    graph export "output/figures/Mtc_noprovision.png", replace width(1200)
restore

display "Written: output/figures/Mtc_noprovision.png"

display "Replication completed successfully."
log close
