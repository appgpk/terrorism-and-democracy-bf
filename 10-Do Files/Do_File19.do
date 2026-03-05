clear
use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample2c.dta", clear
bysort sub_exp depart_id: egen treated_gtd = max(treat)
keep sub_exp depart_id treated_gtd

levelsof sub_exp, local(alist)
foreach j of numlist `alist' { 
	levelsof depart_id if treated_gtd ==1 & sub_exp == `j'
}

levelsof sub_exp, local(alist)
foreach j of numlist `alist' { 
	levelsof depart_id if treated_gtd ==0 & sub_exp == `j'
}



use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample2a.dta", clear
bysort sub_exp depart_id: egen treated_acled = max(treat)
keep sub_exp depart_id treated_acled


levelsof sub_exp, local(alist)
foreach j of numlist `alist' { 
	levelsof depart_id if treated_acled ==1 & sub_exp == `j'
}

levelsof sub_exp, local(alist)
foreach j of numlist `alist' { 
	levelsof depart_id if treated_acled ==0 & sub_exp == `j'
}
