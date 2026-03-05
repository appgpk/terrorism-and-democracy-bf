clear
use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample3a.dta", clear

* Terrorism ==> Make people think government is uncapable of protecting them ==> They loose trust in the government ==> Less support for democracy
qui drop president_trust gov_handle_conflict
gen log_production  =log(production)
gen log_pop = log(1+population)

global respondent_control2 "gender_respondent religion_category education_respondent employment_status age ethnic_national_identity attend_community_meeting level_freedom level_corruption"

global control_1 "news" 

global control_2 "utilities_index comm_fin_index security_index economic_infra_index"

global control_3 "total_points_ic enrollment log_production attack_lag log_pop nbr_accicent nbr_vols nbr_escroquerie"

global control_4 "attacktype1 attacktype2 attacktype3 attacktype4 attacktype5 attacktype6"

global covariates "d_ouagadougou dist_gem_max d_kidal d_tillaberi d_airport dist_water_max dist_petrol_max dist_gold_max dist_road_max urban"
 
tab event_time, gen(_Ievent_tim_)
drop _Ievent_tim_3
gen _Ievent_tim_3 = 0

replace trust_president = trust_pres_pm if trust_president ==.
gen president_trust = (trust_president==3|trust_president==2)
replace president_trust = . if trust_president ==-1|trust_president == 9 |trust_president ==8 |trust_president == 998
drop trust_president

gen army_trust = (trust_army == 3|trust_army ==2)
replace army_trust = . if  trust_army == -1 | trust_army == 8|trust_army == 9 | trust_army==.
	
	
replace trust_parliament = . if inlist(trust_parliament, -1, 8, 9, 94) 
replace trust_electoral_commission = . if inlist( trust_electoral_commission, -1, 8, 9, 94) 
gen parliament_trust = inlist(trust_parliament, 2, 3)|inlist( trust_electoral_commission, 2,3)
	

foreach y in president_trust parliament_trust army_trust {
    reghdfe `y' i.treat##i._Ievent_tim_1 i.treat##i._Ievent_tim_2  i.treat##i._Ievent_tim_3 i.treat##i._Ievent_tim_4 i.treat##i._Ievent_tim_5 i.treat##i._Ievent_tim_6  $respondent_control2 $control_1 $control_2 $control_3 $control_4 $covariates [aw = stack_weight], absorb(depart_id#sub_exp sub_exp#event_time) vce(cluster depart_id)
    est sto `y'
	lincom (1.treat#1._Ievent_tim_4 + 1.treat#1._Ievent_tim_5 + 1.treat#1._Ievent_tim_6)/3	
	if _rc==0 {
        local coef : display %5.2f r(estimate)
        local se   : display %5.2f r(se)
        local p    = r(p)

        * Stars based on p-value
        local stars ""
        if (`p' < 0.001) local stars "***"
        else if (`p' < 0.01) local stars "**"
        else if (`p' < 0.05) local stars "*"

        * 1) Pretty text row with stars
        estadd local  post_treat = "`coef'\sym{`stars'}", replace
        * 2) Numeric scalars too (optional; useful if you also want a numeric SE line)
        estadd scalar post_treat_avg = r(estimate), replace
        estadd scalar post_treat_se  = r(se),       replace
    }
    else {
        estadd local  post_treat = "NA", replace
        estadd scalar post_treat_avg = .,  replace
        estadd scalar post_treat_se  = .,  replace
}
}
esttab president_trust parliament_trust army_trust ///
    using "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Tables/Table3a.tex", ///
    b(2) se star(* 0.05 ** 0.01 *** 0.001) ///
    keep(1.treat#1*) ///
	coeflabels( ///
        1.treat#1._Ievent_tim_1 "Treated $\times$ Event-time, -3" ///
		1.treat#1._Ievent_tim_2 "Treated $\times$ Event-time, -2" ///
        1.treat#1._Ievent_tim_4 "Treated $\times$  Event-time, 0" ///
        1.treat#1._Ievent_tim_5 "Treated $\times$  Event-time, +1" ///
        1.treat#1._Ievent_tim_6 "Treated $\times$  Event-time, +2" ///
    ) ///
	mtitles("President trust" "Parliament/EC trust" "Army trust") ///
    stats(post_treat post_treat_se r2 N , ///
          labels("Treated $\times$ Post" " " "R-Squared" "N" )) ///
replace

	