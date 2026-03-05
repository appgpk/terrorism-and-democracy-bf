clear
use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample3f.dta", clear

gen log_production  =log(production)
gen log_pop = log(1+population)	
	
		
global control_3 "total_points_ic enrollment log_production  log_pop nbr_accicent nbr_vols nbr_escroquerie nbr_room"

global control_4 "attacktype1 attacktype2 attacktype3 attacktype4 attacktype5 attacktype6"

global covariates "d_ouagadougou dist_gem_max d_kidal d_tillaberi d_airport dist_water_max dist_petrol_max dist_gold_max dist_road_max urban"
reghdfe flow_year_net i.treat##i.post  $control_3 $control_4 $covariates [aw = stack_weight], absorb(depart_id#sub_exp sub_exp#event_time) vce(cluster depart_id)

