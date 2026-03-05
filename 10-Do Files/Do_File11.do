clear
use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample3b.dta", clear

* Terrorism ==> Make people think government is uncapable of protecting them ==> They loose trust in the government ==> Less support for democracy
qui drop president_trust gov_handle_conflict
gen log_production  =log(production)
gen log_pop = log(1+population)

global respondent_control2 "gender_respondent religion_category education_respondent employment_status age ethnic_national_identity attend_community_meeting"

global control_1 "news" 

global control_2 "utilities_index comm_fin_index security_index economic_infra_index"

global control_3 "total_points_ic enrollment log_production attack_lag log_pop nbr_accicent nbr_vols nbr_escroquerie"

global control_4 "attacktype1 attacktype2 attacktype3 attacktype4 attacktype5 attacktype6"

global covariates "d_ouagadougou dist_gem_max d_kidal d_tillaberi d_airport dist_water_max dist_petrol_max dist_gold_max dist_road_max urban"
 
tab event_time, gen(_Ievent_tim_)
drop _Ievent_tim_3
gen _Ievent_tim_3 = 0

gen gov_handle_conflict = 0
replace gov_handle_conflict = 1 if handling_violence_extremists == 3 | handling_violence_extremists == 4 
replace gov_handle_conflict = . if handling_violence_extremists == 8|handling_violence_extremists ==9|handling_violence_extremists==.

reghdfe gov_handle_conflict i.treat##i.post $respondent_control2 $control_1 $control_2 $control_3 $control_4 $covariates  [aw = stack_weight], absorb(treat event_time) vce(cluster depart_id)
