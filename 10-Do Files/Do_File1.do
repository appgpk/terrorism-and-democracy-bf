clear
use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample2a.dta", clear

preserve
keep depart_id year ind_id sub_exp
save "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/inacled.dta", replace
restore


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
*23
foreach y in pref_military1{
     reghdfe `y' i.treat##i._Ievent_tim_1 i.treat##i._Ievent_tim_2  i.treat##i._Ievent_tim_3 i.treat##i._Ievent_tim_4 i.treat##i._Ievent_tim_5 i.treat##i._Ievent_tim_6  $respondent_control2 $control_1 $control_2 $control_3 $control_4 $covariates [aw = stack_weight], absorb(depart_id#sub_exp sub_exp#event_time) vce(cluster depart_id)
	est sto `y'
	honestdid, pre(8 14) post( 29 35) mvec(0(0.05)0.5) coefplot ytitle("{stSerif:95% Robust CI}") xtitle("{stSerif:Mbar}")  type(relative) yscale(range(-0.5 2))
	graph export "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Graphs/`y'_honestdid_relative.png", replace


	honestdid, pre(8 14) post( 29 35)  mvec(0(0.05)0.5) delta(sd) coefplot ytitle("{stSerif:95% Robust CI}") xtitle("{stSerif:Mbar}")  yscale(range(-0.5 2))
	graph export "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Graphs/`y'_honestdid_smoothness.png", replace
}

foreach y in pref3{
     reghdfe `y' i.treat##i._Ievent_tim_1 i.treat##i._Ievent_tim_2  i.treat##i._Ievent_tim_3 i.treat##i._Ievent_tim_4 i.treat##i._Ievent_tim_5 i.treat##i._Ievent_tim_6  $respondent_control2 $control_1 $control_2 $control_3 $control_4 $covariates [aw = stack_weight], absorb(depart_id#sub_exp sub_exp#event_time) vce(cluster depart_id)
	est sto `y'
	honestdid, pre(8 14) post( 29 35) mvec(0(0.05)0.5) coefplot ytitle("{stSerif:95% Robust CI}") xtitle("{stSerif:Mbar}")  type(relative) 
	graph export "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Graphs/`y'_honestdid_relative.png", replace


	honestdid, pre(8 14) post( 29 35)  mvec(0(0.05)0.5) delta(sd) coefplot ytitle("{stSerif:95% Robust CI}") xtitle("{stSerif:Mbar}") 
	graph export "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Graphs/`y'_honestdid_smoothness.png", replace
}
est sto clear
foreach y in pref_military1 pref3{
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
esttab pref_military1 ///
    using "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Tables/Table2a.tex", ///
    b(2) se star(* 0.05 ** 0.01 *** 0.001) ///
    keep(1.treat#1*) ///
	coeflabels( ///
        1.treat#1._Ievent_tim_1 "Treated $\times$ Event-time, -3" ///
		1.treat#1._Ievent_tim_2 "Treated $\times$ Event-time, -2" ///
        1.treat#1._Ievent_tim_4 "Treated $\times$  Event-time, 0" ///
        1.treat#1._Ievent_tim_5 "Treated $\times$  Event-time, +1" ///
        1.treat#1._Ievent_tim_6 "Treated $\times$  Event-time, +2" ///
    ) ///
	mtitles("Military rule" "Support democracy") ///
    stats(post_treat post_treat_se r2 N , ///
          labels("Treated $\times$ Post" " " "R-Squared" "N" )) ///
replace


    
foreach y in pref_military1 {
    capture noisily {  
        coefplot `y', ///
            keep(1.treat#1._Ievent_tim_* 1.treat#0._Ievent_tim_3) ///
            omitted baselevels ///
            vertical ///
            title("{stSerif:Event-Study Coefficients on Support for Military rule}" , color(black) size(large) ) ///
            yline(0, lpattern(dash) lcolor(gs10)) ///
            ytitle("{stSerif:Coefficients}") ///
            rename( ///
                1.treat#1._Ievent_tim_1 = "-3" ///
                1.treat#1._Ievent_tim_2 = "-2" ///
                1.treat#0._Ievent_tim_3 = "-1" ///
                1.treat#1._Ievent_tim_4 = "0" ///
                1.treat#1._Ievent_tim_5 = "1" ///
                1.treat#1._Ievent_tim_6 = "2" ///
            ) ///
            xtitle("{stSerif:Years Since Treatment}") ///
            graphregion(fcolor(white) lcolor(white)) plotregion(color(white)) ///
            ciopts(recast(rcap) lwidth(*0.8) lcolor(gs8)) ///
            mcolor(black) msymbol(O) levels(95)

        graph export "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Graphs/`y'_2a.png", ///
            as(png) replace
    }

    if _rc != 0 {
        di "Warning: Could not create graph for `y'"
    }
}
 
foreach y in pref3 {
    capture noisily {  
        coefplot `y', ///
            keep(1.treat#1._Ievent_tim_* 1.treat#0._Ievent_tim_3) ///
            omitted baselevels ///
            vertical ///
            title("{stSerif:Event-Study Coefficients on Support for Democracy}" , color(black) size(large) ) ///
            yline(0, lpattern(dash) lcolor(gs10)) ///
            ytitle("{stSerif:Coefficients}") ///
            rename( ///
                1.treat#1._Ievent_tim_1 = "-3" ///
                1.treat#1._Ievent_tim_2 = "-2" ///
                1.treat#0._Ievent_tim_3 = "-1" ///
                1.treat#1._Ievent_tim_4 = "0" ///
                1.treat#1._Ievent_tim_5 = "1" ///
                1.treat#1._Ievent_tim_6 = "2" ///
            ) ///
            xtitle("{stSerif:Years Since Treatment}") ///
            graphregion(fcolor(white) lcolor(white)) plotregion(color(white)) ///
            ciopts(recast(rcap) lwidth(*0.8) lcolor(gs8)) ///
            mcolor(black) msymbol(O) levels(95) 		
			graph export "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Graphs/`y'_2a.png", as(png) replace
    }
    if _rc != 0 {
        di "Warning: Could not create graph for `y'"
    }	

}
 
    

