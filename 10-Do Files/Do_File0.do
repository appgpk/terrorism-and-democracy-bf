*******************************************************************************************************************

use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample1a.dta",clear

global covariates population production 

foreach v of varlist $covariates {
	replace `v' =log(1+`v')
}	

global covariates dist_water_max dist_petrol_max dist_gold_max dist_gem_max

foreach v of varlist $covariates {
	replace `v' =`v'/1000
}	

xtset depart_id year
drop if success==.
	
bysort depart_id year: gen counter=_n

* Constructed using Boundaries
label var d_kidal "Distance to Kidal (km)"
label var d_ouagadougou "Distance to Ouagadougou (Capital) (km)"
label var d_tillaberi "Distance to Tillabéri (km)"
label var d_airport "Distance to International Airport (km)"
label var urban "Urban"

* Statistic 
label var death "Number of deaths"
label var birth "Number of births"
label var enrollment "Enrollment in Primary School"
label var nbr_accicent  "Number of traffic accidents"
label var nbr_escroquerie "Number of scams"
label var nbr_vols "Number of robberies"

label var nbr_room "Number of rooms"
label var production "Cereal production by province"


* Aid Data
label var dist_water_max "Distance to water (km)"
label var dist_petrol_max "Distance to onshore Petroleum (km)"
label var dist_gold_max "Distance to lootable gold deposit (km)"
label var dist_gem_max "Distance to gemstone deposit (km)"
label var dist_road_max "Distance to road (km)"
label var population "Department Population"

* Coming from the World Bank SUPRENUM
label var total_points_sd "Public services (Points)" 
label var total_points_ic "Institutional capacity (Points)"
label var value_taxes_raised "Tax revenue per capita"
label var students_admitted_exam "Students admitted for Primary School Exam"
label var assisted_deliveries "Number of assisted deliveries"
label var vaccination_coverage "Number of infants 0-11 vaccinated"

*Indent municipality labels


global covariates population death birth value_taxes_raised production urban d_kidal d_ouagadougou d_tillaberi d_airport dist_water_max dist_petrol_max dist_gold_max dist_gem_max dist_road_max total_points_sd total_points_ic students_admitted_exam enrollment nbr_vols nbr_escroquerie nbr_accicent vaccination_coverage assisted_deliveries nbr_room	

foreach v of varlist $covariates {
	label variable `v' `" \hspace{.5em} `: variable label `v''"'
}	


* DEMOGRAPHIC
label var population ///
"\emph{Demographic:}\vspace*{.2em} \\ \hspace{.5em} Population"
			
		
* ECONOMIC
label var value_taxes_raised ///
"\emph{Economic:}\vspace*{.2em} \\ \hspace{.5em} Tax revenue per capita"

* GEOGRAPHIC / RESOURCES
label var urban ///
"\emph{Geographic \& Resources:}\vspace*{.2em} \\ \hspace{.5em} Urban"


* EDUCATION
label var students_admitted_exam ///
"\emph{Education:}\vspace*{.2em} \\ \hspace{.5em} Primary school enrollment"



* PUBLIC SERVICES / INSTITUTIONS (Social assistance block analogue)
label var total_points_sd ///
"\emph{Public services \& institutions:}\vspace*{.2em} \\ \hspace{.5em} Public services (points)"

* HEALTH
label var vaccination_coverage ///
"\emph{Health:}\vspace*{.2em} \\ \hspace{.5em} Number of infants 0-11 vaccinated"

* ROAD ACCIDENTS / CRIME
label var nbr_vols ///
"\emph{Road accidents \& crime:}\vspace*{.2em} \\ \hspace{.5em} Traffic accidents"

* TOURISM / HOUSING (adapt the wording to what nbr_room really is)
label var nbr_room ///
"\emph{Tourism / housing:}\vspace*{.2em} \\ \hspace{.5em} Number of rooms"


balancetable success $covariates using "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Tables/Table1a.tex" if time_to_attack == -1 & counter ==1 ,  replace booktabs  nostars nonumbers varlabels observationscolumn wide(diff pval mean) pvalues staraux ctitles("$\bar{Y_0}$" "$\bar{Y_1}$" "$\hat\beta$" "p-value $ H_0: \beta = 0$" "\(N \)") sd(par([ ])) pval(nopar) vce(cluster depart_id) format( %9.2f)


					
************************************************
*Balance across attacks
************************************************
use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample1b.dta", clear

label var attacktype1 "Armed Assault Attacks"
label var attacktype2 "Bombing/Explosion Attacks"
label var attacktype3 "Facility/Infrastructure Attacks"
label var attacktype4 "Kidnapping Attacks"
label var attacktype5 "Unarmed AssaultAttacks"
label var attacktype6 "Others Attacks"

* ACLED
label var attacks_per_id "Number of Attacks"

global attack_vars attacks_per_id attacktype1 attacktype2 attacktype3 attacktype4 attacktype5 attacktype6 
										
	
*Indent labels labels
foreach v of varlist $attack_vars {
	label variable `v' `" \hspace{.5em} `: variable label `v''"'
}

//Relabel headers
label var attacks_per_id "\emph{Attack characteristics::}\vspace*{.2em} \\ \hspace{.5em} Number of attacks"

//Create Balance Table
	balancetable successful $attack_vars using "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Tables/Table1b.tex" ,  replace booktabs  nostars nonumbers varlabels observationscolumn wide(diff pval mean) pvalues staraux ctitles("$\bar{Y_0}$" "$\bar{Y_1}$" "$\hat\beta$" "p-value $ H_0: \beta = 0$" "\(N \)") sd(par([ ])) pval(nopar) vce(cluster depart_id) format( %9.2f)		
									
				






