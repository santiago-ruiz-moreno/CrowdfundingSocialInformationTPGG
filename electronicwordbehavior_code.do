*
* Author:  J. Santiago Ruiz M.
* Email:   johan.santiago.ruiz.moreno@wu.ac.at
* Content: Statistical analysis for experiment on the effects of social
*          information in the context of threshold public good games
*          with multiple accounts.

clear

set seed 339487731

graph set window fontface "Times New Roman"

set cformat %9.2f

set pformat %3.2f

set sformat %4.2f

cd "C:\Users\jruizmor\OneDrive - WU Wien\02 Effects of information in public digital channels\03 Data"

import excel  data_electronicwordbehavior_13112024, firstrow

*** SECTION O: ENCODING AND GENERATING VARIABLES

encode participantcode, gen(participantcode_encoded)

encode participanttreatment, gen(participanttreatment_encoded)

label define treatment_labels 1 "Control" 2 "Treatment"

label values participanttreatment_encoded treatment_labels

encode coord_last_period, gen(coord_last_period_encoded)

encode group_id_session, gen(group_id_session_encoded)

gen total_contribution_percentage = total_contribution / 220

gen relative_cont_no_d = total_contributions_no_diamond/ 220

gen contpublic_diamond_percentage = pub_diam_contrib  / 220

gen contpublic_square_percentage = pub_sq_contrib / 220

gen contpublic_rectangle_percentage = pub_rect_contrib  / 220

gen contpublic_trapezoid_percentage = pub_trap_contrib  / 220

gen full_contributor_di = (contpublic_diamond_percentage == 1)

gen free_rider_di = (contpublic_diamond_percentage == 0)

gen full_contributor_re = (contpublic_rectangle_percentage == 1)

gen free_rider_re = (contpublic_rectangle_percentage == 0)

gen full_contributor_tr = (contpublic_trapezoid_percentage == 1)

gen free_rider_tr = (contpublic_trapezoid_percentage == 0)

gen full_contributor_sq = (contpublic_square_percentage == 1)

gen free_rider_sq = (contpublic_square_percentage == 0)

gen coordination_t = (total_bonus > 0)

gen threshold_more_0 = (total_bonus > 0)

gen threshold_more_2 = (total_bonus > 2)

gen threshold_more_3 = (total_bonus > 3)

encode sessioncode, gen(enc_sessioncode)

encode post_survey1playerprosocial_h, gen(enc_prosocial_h)

encode post_survey1playerprosocial_e, gen(enc_prosocial_e)

encode post_survey1playerprosocial_g, gen(enc_prosocial_g)

encode post_survey1playerprosocial_s, gen(enc_prosocial_s)

encode post_survey1playerprosocial_f, gen(enc_prosocial_f)

recode enc_prosocial_h ( 1=1 "Strongly disagree") (2=2 "Disagree") (3=3 "Neither agree nor disagree") (4=4 "Agree") (5=5 "Strongly agree"), gen(renc_prosocial_help)

recode enc_prosocial_e     ( 1=1 "Strongly disagree") (2=2 "Disagree") (3=3 "Neither agree nor disagree") (4=4 "Agree") (5=5 "Strongly agree"), gen(renc_prosocial_enjoy)

recode enc_prosocial_g ( 1=1 "Strongly disagree") (2=2 "Disagree") (3=3 "Neither agree nor disagree") (4=4 "Agree") (5=5 "Strongly agree"), gen(renc_prosocial_give_time)

recode enc_prosocial_s ( 1=1 "Strongly disagree") (2=2 "Disagree") (3=3 "Neither agree nor disagree") (4=4 "Agree") (5=5 "Strongly agree"), gen(renc_prosocial_share_resources)

recode enc_prosocial_f ( 1=1 "Strongly disagree") (2=2 "Disagree") (3=3 "Neither agree nor disagree") (4=4 "Agree") (5=5 "Strongly agree"), gen(renc_prosocial_feel_good)

encode post_survey1playerage, gen(enc_playerage)

encode post_survey1playergender, gen(enc_playergender)

encode post_survey1playermonthly_inc, gen(enc_playerincome)

label define income_lbl 1 "Less than 250 euros" ///
                        2 "250 - 500 euros" ///
                        3 "500 - 1000 euros" ///
                        4 "1000 - 2000 euros" ///
                        5 "2001 - 3000 euros"

label values enc_playerincome income_lbl

egen prosocial_index_2 = rowmean(renc_prosocial_help renc_prosocial_enjoy renc_prosocial_give_time renc_prosocial_share_resources renc_prosocial_feel_good)

gen prosocial_index_binary = (prosocial_index_2 >= 2.5)

xtset participantcode_encoded round

gen lag_sq = L.count_contrib_sq/participants_in_session

gen lag_di = L.count_contrib_diam/participants_in_session

gen lag_tr = L.count_contrib_trap/participants_in_session

gen lag_re = L.count_contrib_rect/participants_in_session

gen lag_top_re   = L.top_rectangle

gen lag_last_re  = L.last_rectangle

gen lag_top_sq   = L.top_square

gen lag_last_sq  = L.last_square

gen lag_top_tr   = L.top_trapezoid

gen lag_last_tr  = L.last_trapezoid

gen lag_top_di   = L.top_diamond

gen lag_last_di   = L.last_diamond

gen lag_round_payoff = L.round_payoff

summarize lag_re, meanonly
gen lag_re_centered = lag_re - r(mean)

summarize lag_sq, meanonly
gen lag_sq_centered = lag_sq - r(mean)

summarize lag_tr, meanonly
gen lag_tr_centered = lag_tr - r(mean)

summarize lag_di, meanonly
gen lag_di_centered = lag_di - r(mean)

gen lag_sq_centered_squared = lag_sq_centered^2

gen lag_di_centered_squared = lag_di_centered^2

gen lag_tr_centered_squared = lag_tr_centered^2

gen lag_re_centered_squared = lag_re_centered^2

gen lag_sq_centered_cubic = lag_sq_centered^3

gen lag_di_centered_cubic = lag_di_centered^3

gen lag_tr_centered_cubic = lag_tr_centered^3

gen lag_re_centered_cubic = lag_re_centered^3

gen priv_acc_contrib_percentage = priv_acc_contrib/220



* SECTION 1: CHECKING SAMPLE BALANCE

preserve
keep participantcode_encoded participanttreatment_encoded  total_contribution_percentage round_payoff free_rider full_contributor round

duplicates drop 

ranksum total_contribution_percentage, by(participanttreatment_encoded)
ranksum round_payoff, by(participanttreatment_encoded)
ranksum free_rider, by(participanttreatment_encoded)
ranksum full_contributor, by(participanttreatment_encoded)

collapse (mean) mean_tc = total_contribution_percentage ///
         (sd) sd_tc = total_contribution_percentage ///
		 (mean) mean_rp = round_payoff ///
         (sd) sd_rp = round_payoff ///
		 (mean) mean_fr = free_rider ///
		 (mean) mean_fc = full_contributor,  ///
         by(participanttreatment_encoded)

restore

preserve
keep group_id_session_encoded participanttreatment_encoded total_bonus 
duplicates drop
ranksum total_bonus, by(participanttreatment_encoded)
collapse (mean) mean_tb = total_bonus, ///
         by(participanttreatment_encoded)
restore

keep if round != 1 & round != 10 

* SECTION 2: REGRESSIONS

preserve
drop if total_contribution_percentage == 1 | total_contribution_percentage == 0
regress total_contribution_percentage  ///
    participanttreatment_encoded 
estimates store model_rel_cont_ot
restore

preserve
drop if total_contribution_percentage == 1 | total_contribution_percentage == 0
meglm total_contribution_percentage  ///
    participanttreatment_encoded ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_rel_cont_ot_2
restore

preserve
drop if total_contribution_percentage == 1 | total_contribution_percentage == 0
meglm total_contribution_percentage  ///
    participanttreatment_encoded##i1.coord_last_period_encoded round ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_rel_cont_wcon_t1
parmest, norestore
* Hom-Bonferroni Corrections
gen treat_related = strpos(parm, "participanttreatment_encoded") > 0
keep if treat_related & estimate != 0
sort p
gen rank = _n
gen N = _N
gen p_holm = .
forvalues i = 1/`=_N' {
    replace p_holm = min(1, (N - `i' + 1) * p) in `i'
}
list parm estimate p p_holm
restore

esttab model_rel_cont_ot model_rel_cont_ot_2  model_rel_cont_wcon_t1 using temp_02012025.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)

preserve
drop if total_contribution_percentage == 1 | total_contribution_percentage == 0
meglm total_contribution_percentage  ///
    participanttreatment_encoded##i1.coord_last_period_encoded  ///
	i.participanttreatment_encoded##c.prosocial_index_2 round  ///
	prosocial_index_2 enc_playergender enc_playerincome round ///
   || group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_rel_cont
restore

preserve
drop if total_contribution_percentage == 1 | total_contribution_percentage == 0
regress total_contribution_percentage  ///
    participanttreatment_encoded##i1.coord_last_period_encoded  ///
	i.participanttreatment_encoded##c.prosocial_index_2 round  ///
	prosocial_index_2 enc_playerage enc_playergender enc_playerincome round 
restore

* Contributions are not even affected significantly by previous levels of round payoffs

regress full_contributor  /// 
    participanttreatment_encoded , vce(robust)
estimates store model_full_contributor_lr_1
	
logit full_contributor  /// 
    participanttreatment_encoded , vce(robust)
estimates store model_full_contributor_lo_1

melogit full_contributor  /// 
    participanttreatment_encoded ///
   || group_id_session_encoded: || participantcode_encoded:, vce(robust) 
estimates store model_full_contributor_me_1

esttab model_full_contributor_lr_1 model_full_contributor_lo_1 model_full_contributor_me_1 using temp.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)

melogit full_contributor  /// 
    participanttreatment_encoded##i1.coord_last_period_encoded round ///
   || group_id_session_encoded: || participantcode_encoded:, vce(robust) 
estimates store model_full_contributor_t1


melogit full_contributor  /// 
    participanttreatment_encoded##i1.coord_last_period_encoded  ///
	i.participanttreatment_encoded##c.prosocial_index_2 round  ///
	prosocial_index_2 enc_playergender enc_playerincome round ///
   || group_id_session_encoded: || participantcode_encoded:, vce(robust) 
estimates store model_full_contributor

regress free_rider  ///
    participanttreatment_encoded 

melogit free_rider  ///
    participanttreatment_encoded##i1.coord_last_period_encoded round  ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_free_rider_ot_t1

melogit free_rider  ///
    participanttreatment_encoded##i1.coord_last_period_encoded  ///
	i.participanttreatment_encoded##c.prosocial_index_2 round  ///
	prosocial_index_2  enc_playergender enc_playerincome round ///
   || group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_free_rider

* Neither GLM nor LOGIT are suited for it
* Posssibility of running logit regressions for the probability of reaching 1,2,3, and thresholds instead.

regress  total_bonus ///
    participanttreatment_encoded

meologit total_bonus  ///
    participanttreatment_encoded##i1.coord_last_period_encoded round ///
	|| group_id_session_encoded:, vce(robust)
estimates store model_total_bonus_ot_t1

* Even when disentangling the number of diff thresholds there is no stat sign diff.
melogit threshold_more_0 ///
 participanttreatment_encoded ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates

melogit threshold_more_2 ///
 participanttreatment_encoded ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates

melogit threshold_more_3 ///
 participanttreatment_encoded ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates

meologit total_bonus  ///
    participanttreatment_encoded##i1.coord_last_period_encoded  ///
	i.participanttreatment_encoded##c.prosocial_index_2 round  ///
	prosocial_index_2 enc_playergender enc_playerincome round ///
   || group_id_session_encoded: || participantcode_encoded: 
estimates store model_total_bonus  

esttab model_rel_cont_wcon_t1 model_full_contributor_t1 model_free_rider_ot_t1 model_total_bonus_ot_t1 using temp_02012025.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)

* ROUND PAYOFFS

meglm round_payoff  ///
    participanttreatment_encoded   ///
   || group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_round_payoff_ot

meglm round_payoff  ///
    participanttreatment_encoded##i1.coord_last_period_encoded  ///
	i.participanttreatment_encoded##c.prosocial_index_2 round  ///
	prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///
   || group_id_session_encoded: || participantcode_encoded: , vce(robust)
estimates store model_round_payoff

esttab model_rel_cont_ot model_full_contributor_ot model_free_rider_ot model_round_payoff_ot model_total_bonus_ot using temp_02012025.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)

esttab model_rel_cont model_full_contributor model_free_rider model_round_payoff model_total_bonus using temp_02012025.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)
	
esttab model_rel_cont_wcon using temp_02012025.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)
		
* SECTION 2.1 REGRESSION PER ACCOUNT: EXPLORATORY

* TRAPEZOID

preserve
drop if contpublic_trapezoid_percentage == 1 & contpublic_trapezoid_percentage == 0
meglm contpublic_trapezoid_percentage ///
    i.participanttreatment_encoded##c.lag_tr ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_tr_percentage_ot_t2
restore

preserve
drop if contpublic_trapezoid_percentage == 1 & contpublic_trapezoid_percentage == 0
meglm contpublic_trapezoid_percentage ///
    i.participanttreatment_encoded##c.lag_tr ///
    i.participanttreatment_encoded##i1.coord_last_period_encoded ///
	i.participanttreatment_encoded##c.prosocial_index_2   ///
    prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_tr_percentage
restore

melogit free_rider_tr ///
    i.participanttreatment_encoded##c.lag_tr  ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded  ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_tr_fr_ot_t2

melogit free_rider_tr ///
    i.participanttreatment_encoded##i1.coord_last_period_encoded ///
    i.participanttreatment_encoded##c.lag_tr ///
	i.participanttreatment_encoded##c.prosocial_index_2 ///
    prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_tr_fr

* DIAMOND

preserve
drop if contpublic_diamond_percentage == 1 & contpublic_diamond_percentage == 0
meglm contpublic_diamond_percentage ///
    i.participanttreatment_encoded##c.lag_di  ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded  ///
	|| group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_di_percentage_ot_t2
parmest, norestore
* Hom-Bonferroni Corrections
gen treat_related = strpos(parm, "participanttreatment_encoded") > 0
keep if treat_related & estimate != 0
sort p
gen rank = _n
gen N = _N
gen p_holm = .
forvalues i = 1/`=_N' {
    replace p_holm = min(1, (N - `i' + 1) * p) in `i'
}
list parm estimate p p_holm
restore

preserve
drop if contpublic_diamond_percentage == 1 & contpublic_diamond_percentage == 0
meglm contpublic_diamond_percentage ///
    i.participanttreatment_encoded##c.lag_di ///
    i.participanttreatment_encoded##i1.coord_last_period_encoded ///
	i.participanttreatment_encoded##c.prosocial_index_2 ///
    prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///    
	|| group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_di_percentage

restore


preserve
drop if contpublic_diamond_percentage == 1 & contpublic_diamond_percentage == 0
logit contpublic_diamond_percentage ///
    i.participanttreatment_encoded , vce(robust) 
restore


melogit free_rider_di ///
    i.participanttreatment_encoded##c.lag_di ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_di_fr_ot_t2
parmest, norestore
* Hom-Bonferroni Corrections
gen treat_related = strpos(parm, "participanttreatment_encoded") > 0
keep if treat_related & estimate != 0
sort p
gen rank = _n
gen N = _N
gen p_holm = .
forvalues i = 1/`=_N' {
    replace p_holm = min(1, (N - `i' + 1) * p) in `i'
}
list parm estimate p p_holm
restore


melogit free_rider_di ///
    i.participanttreatment_encoded##c.lag_di ///
    i.participanttreatment_encoded##i1.coord_last_period_encoded ///
	i.participanttreatment_encoded##c.prosocial_index_2 ///
    prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_di_fr

* SQUARE

preserve
drop if contpublic_square_percentage == 1 & contpublic_square_percentage == 0
meglm contpublic_square_percentage ///
    i.participanttreatment_encoded##c.lag_sq ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_sq_percentage_ot_t2
restore

preserve
drop if contpublic_square_percentage == 1 & contpublic_square_percentage == 0
meglm contpublic_square_percentage ///
    i.participanttreatment_encoded##c.lag_sq ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded ///
	i.participanttreatment_encoded##c.prosocial_index_2 ///
    prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_sq_percentage
restore

melogit free_rider_sq ///
    i.participanttreatment_encoded##c.lag_sq ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded  ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_sq_fr_ot_t2

melogit free_rider_sq ///
    i.participanttreatment_encoded##c.lag_sq ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded ///
	i.participanttreatment_encoded##c.prosocial_index_2   ///
    prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_sq_fr

* RECTANGLE

preserve 
drop if contpublic_rectangle_percentage == 1 & contpublic_rectangle_percentage == 0
meglm contpublic_rectangle_percentage ///
    i.participanttreatment_encoded##c.lag_re ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded  ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_re_percentage_ot_t2
restore

preserve 
drop if contpublic_rectangle_percentage == 1 & contpublic_rectangle_percentage == 0
meglm contpublic_rectangle_percentage ///
    i.participanttreatment_encoded##c.lag_re ///
    i.participanttreatment_encoded##i1.coord_last_period_encoded ///
	i.participanttreatment_encoded##c.prosocial_index_2 ///
    prosocial_index_2 enc_playerage enc_playergender enc_playerincome round ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_re_percentage
restore

melogit free_rider_re  ///
    i.participanttreatment_encoded##c.lag_re ///
	i.participanttreatment_encoded##i1.coord_last_period_encoded  ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_re_fr_ot_t2

melogit free_rider_re  ///
    i.participanttreatment_encoded##c.lag_re ///
    i.participanttreatment_encoded##i1.coord_last_period_encoded ///
	i.participanttreatment_encoded##c.prosocial_index_2 ///
    prosocial_index_2 enc_playerage i1.enc_playergender enc_playerincome round ///
    || group_id_session_encoded: ||participantcode_encoded:, vce(robust) 
estimates store model_re_fr

esttab model_di_percentage_ot_t2 model_di_fr_ot_t2 model_sq_percentage_ot_t2 model_sq_fr_ot_t2 model_re_percentage_ot_t2 model_re_fr_ot_t2 model_tr_percentage_ot_t2 model_tr_fr_ot_t2 using temp_02012025.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)

	
esttab model_di_percentage model_di_fr model_sq_percentage model_sq_fr model_re_percentage model_re_fr model_tr_percentage model_tr_fr using temp_02012025.tex, ///
    replace ///
    se ///
    stats(N ll chi2 p, fmt(%9.2f %9.2f %9.2f %9.2f) labels("Observations" "Log-Likelihood" "Wald Chi-Squared" "Prob > Chi-Squared")) ///
    label ///
    alignment(D{.}{.}{-1}) ///
    tex ///
    b(%9.2f) ///
    se(%9.2f)
	
	
* Does the provision of social information reduces wasteful contributions ?
	
meglm wasteful_diamond  ///
    i.participanttreatment_encoded##c.lag_di ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_rel_cont

meglm wasteful_rectangle  ///
    i.participanttreatment_encoded##c.lag_re ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_rel_cont

meglm wasteful_trapezoid  ///
    i.participanttreatment_encoded##c.lag_tr ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_rel_cont

meglm wasteful_square ///
    i.participanttreatment_encoded##c.lag_sq ///
	|| group_id_session_encoded: || participantcode_encoded:, vce(robust)
estimates store model_rel_cont
	
* SECTION 3: FIGURES

twoway (histogram total_contribution_percentage  if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick) width(0.05) percent) /// 
   (histogram total_contribution_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick)  width(0.05) percent), ///
    title("Trapezoid") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1)
	
* Diamond histogram
twoway (histogram contpublic_diamond_percentage if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick)  width(0.05)) /// 
   (histogram contpublic_diamond_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick)  width(0.05)), ///
    title("Diamond") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_diamond.gph", replace)

* Square histogram
twoway (histogram contpublic_square_percentage if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick) width(0.05)) /// 
   (histogram contpublic_square_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick)  width(0.05)), ///
    title("Square") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_square.gph", replace)

* Rectangle histogram
twoway (histogram contpublic_rectangle_percentage if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick) width(0.05)) /// 
   (histogram contpublic_rectangle_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick) width(0.05)), ///
    title("Rectangle") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_rectangle.gph", replace)

* Trapezoid histogram
twoway (histogram contpublic_trapezoid_percentage if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick) width(0.05)) /// 
   (histogram contpublic_trapezoid_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick)  width(0.05)), ///
    title("Trapezoid") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_trapezoid.gph", replace)

* Combine saved graphs
graph combine hist_diamond.gph hist_square.gph hist_rectangle.gph hist_trapezoid.gph, ///
    title("Relative Contributions: Histogram (Round 2 to 9)") /// 
    saving("combined_histograms.gph", replace)

	
	

sdtest contpublic_diamond_percentage, by(participanttreatment_encoded)
sdtest contpublic_square_percentage, by(participanttreatment_encoded)
sdtest contpublic_trapezoid_percentage, by(participanttreatment_encoded)
sdtest contpublic_rectangle_percentage, by(participanttreatment_encoded)

robvar contpublic_diamond_percentage, by(participanttreatment_encoded)
robvar contpublic_square_percentage, by(participanttreatment_encoded)
robvar contpublic_trapezoid_percentage, by(participanttreatment_encoded)
robvar contpublic_rectangle_percentage, by(participanttreatment_encoded)
	
* SECTION 3: ASSESSING DIFFERENCES IN TERMS OF THE SD.
preserve

egen sd_diamond = sd(contpublic_diamond_percentage), by(participantcode_encoded)
egen sd_square = sd(contpublic_square_percentage), by(participantcode_encoded)
egen sd_rectangle = sd(contpublic_rectangle_percentage), by(participantcode_encoded)
egen sd_trapezoid = sd(contpublic_trapezoid_percentage), by(participantcode_encoded)
egen sd_contributions = sd(total_contribution_percentage), by(participantcode_encoded)


* SD Diamond histogram
twoway (histogram sd_diamond if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick)  width(0.05)) /// 
   (histogram contpublic_diamond_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick)  width(0.05)), ///
    title("Diamond") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_diamond.gph", replace)

* SD Square histogram
twoway (histogram sd_square if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick) width(0.05)) /// 
   (histogram contpublic_square_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick)  width(0.05)), ///
    title("Square") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_square.gph", replace)

* SD Rectangle histogram
twoway (histogram sd_rectangle if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick) width(0.05)) /// 
   (histogram contpublic_rectangle_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick) width(0.05)), ///
    title("Rectangle") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_rectangle.gph", replace)

* SD Trapezoid histogram
twoway (histogram sd_trapezoid if participanttreatment_encoded == 1, ///
    fcolor(blue*0.3) lcolor(blue) lwidth(thick) width(0.05)) /// 
   (histogram contpublic_trapezoid_percentage if participanttreatment_encoded == 2, ///
    fcolor(red*0.3%50) lcolor(red) lwidth(thick)  width(0.05)), ///
    title("Trapezoid") /// 
    xscale(range(0 1)) /// 
    xtick(0(0.2)1) ///  Set x-axis ticks from 0 to 1 with a spacing of 0.2
    saving("hist_trapezoid.gph", replace)

* SD Combine saved graphs
graph combine hist_diamond.gph hist_square.gph hist_rectangle.gph hist_trapezoid.gph, ///
    saving("combined_histograms.gph", replace)


restore


* Mean Relative Contributions per Round

preserve
collapse (mean) mean_contpublic_diamond=contpublic_diamond_percentage ///
                mean_contpublic_square=contpublic_square_percentage ///
                mean_contpublic_rectangle=contpublic_rectangle_percentage ///
                mean_contpublic_trapezoid=contpublic_trapezoid_percentage, ///
         by(round participanttreatment_encoded)


twoway ///
    (line mean_contpublic_diamond round if participanttreatment_encoded==1, lcolor(blue) lwidth(medium)) ///
    (line mean_contpublic_square round if participanttreatment_encoded==1, lcolor(blue) lwidth(medium)) ///
    (line mean_contpublic_rectangle round if participanttreatment_encoded==1, lcolor(blue) lwidth(medium)) ///
    (line mean_contpublic_trapezoid round if participanttreatment_encoded==1, lcolor(blue) lwidth(medium)) ///
    (line mean_contpublic_diamond round if participanttreatment_encoded==2, lcolor(red) lwidth(medium) lpattern(dash)) ///
    (line mean_contpublic_square round if participanttreatment_encoded==2, lcolor(red) lwidth(medium) lpattern(dash)) ///
    (line mean_contpublic_rectangle round if participanttreatment_encoded==2, lcolor(red) lwidth(medium) lpattern(dash)) ///
    (line mean_contpublic_trapezoid round if participanttreatment_encoded==2, lcolor(red) lwidth(medium) lpattern(dash)) ///
    , ///
      xlabel(1(1)10, labsize(medium)) ///
      ylabel(, labsize(medium) angle(0)) ///
      xtitle("Round") ytitle("Mean % Contribution") ///
      graphregion(margin(10 10 10 10))

restore	

	* (scatter mean_contpublic_diamond round if participanttreatment_encoded==1, msymbol(diamond) mcolor(blue)) /// 
	*(scatter mean_contpublic_diamond round if participanttreatment_encoded==2,  mcolor(red)) /// 
	
	
* Mean Relative Contributions per Round | In absence of coord_last_period
* Reported on the paper only includes Rrouns 2-9

preserve

keep if coord_last_period_encoded == 1

ttest total_contribution_percentage, by(participanttreatment_encoded)

collapse (mean) mean_tc = total_contribution_percentage ///
         (sd) sd_tc = total_contribution_percentage, ///
         by(participanttreatment_encoded)

gen mean_tc_control = mean_tc if participanttreatment_encoded == 1
gen mean_tc_treatment = mean_tc if participanttreatment_encoded == 2


gen upper_tc_control =   mean_tc_control   + sd_tc if participanttreatment_encoded == 1
gen lower_tc_control =   mean_tc_control   - sd_tc if participanttreatment_encoded == 1
gen upper_tc_treatment = mean_tc_treatment + sd_tc if participanttreatment_encoded == 2
gen lower_tc_treatment = mean_tc_treatment - sd_tc if participanttreatment_encoded == 2
gen mean_tc_label = string(mean_tc, "%9.2f")
 

twoway (bar   mean_tc_control participanttreatment_encoded, barwidth(0.5) color(blue*0.7)) /// Control bar
       (bar   mean_tc_treatment participanttreatment_encoded, barwidth(0.5) color(red*0.7)) /// Treatment bar
       (rcap upper_tc_control lower_tc_control participanttreatment_encoded if participanttreatment_encoded == 1, lcolor(black*0.1)) /// Error bars (control)
       (rcap upper_tc_treatment lower_tc_treatment participanttreatment_encoded if participanttreatment_encoded == 2, lcolor(black*0.1)) /// Error bars (treatment)
       (scatter mean_tc participanttreatment_encoded, msymbol(none) mlabel(mean_tc_label) mlabposition(12) mlabcolor(black)), /// Mean value labels
       ytitle("Mean % Contribution") ///
       title("Total Contribution Percentage by Treatment") ///
       saving(bar_tc.gph, replace)
restore

* PCA and Cluster Analysis 

scatter pc2 pc1 ///
    || scatter pc2 pc1 if _clus_3 == 1, mcolor(red) ///
    || scatter pc2 pc1 if _clus_3 == 2, mcolor(green) 
