est clear
clear
use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample3c.dta", clear

* Logs
gen log_production = log(production)
gen log_pop        = log(1 + population)

* Controls
global respondent_control2 "gender_respondent religion_category education_respondent employment_status age ethnic_national_identity attend_community_meeting level_freedom level_corruption"
global control_1 "news"
global control_2 "utilities_index comm_fin_index security_index economic_infra_index"
global control_3 "total_points_ic enrollment log_production attack_lag log_pop nbr_accicent nbr_vols nbr_escroquerie"
global control_4 "attacktype1 attacktype2 attacktype3 attacktype4 attacktype5 attacktype6"
global covariates "d_ouagadougou dist_gem_max d_kidal d_tillaberi d_airport dist_water_max dist_petrol_max dist_gold_max dist_road_max urban"

* Outcomes
gen y_freedom  = inlist(move_security_curfews,1,2)   // 1 if prioritize freedom
gen y_security = inlist(move_security_curfews,3,4)   // 1 if prioritize security
gen fear       = inlist(feared_violence_extremists,1,2) // 1 if feared or experienced extremist violence

drop if inlist(move_security_curfews,5,8,9,-1) | missing(move_security_curfews)

* Regression loop
foreach y in y_freedom y_security fear {
    reghdfe `y' i.treat##i.post ///
        $respondent_control2 $control_1 $control_2 $control_3 $control_4 $covariates ///
        [aw = stack_weight], absorb(depart_id#sub_exp sub_exp#event_time) vce(cluster depart_id)
    est sto `y'
}

* Export table
esttab y_freedom y_security fear ///
    using "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Tables/Table3c.tex", ///
    b(2) se star(* 0.10 ** 0.05 *** 0.01) ///
    keep(1.treat#1.post) ///
    coeflabels(1.treat#1.post "Treated $\times$ Post") ///
    mtitles("Freedom over security" "Security over freedom" "Fear of extremist violence") ///
    stats(r2 N, labels("R-squared" "N")) ///
    replace
