use "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /11-Final Output - Data for Analysis/FinalSample4b.dta", clear		
summ att_placebo

scalar real_att = 1.00  
summ att_placebo
scalar mean_placebo = r(mean)  


twoway ///
    (histogram att_placebo, ///
        color(gs12%60) width(0.03) ///
        percent) ///
    (kdensity att_placebo, ///
        lcolor(blue) lwidth(medthick)) ///
    , ///
    xline(`=real_att', lcolor(red) lwidth(thick)) ///
    xline(`=mean_placebo', lcolor(black) lpattern(dash) lwidth(thick)) ///
    title("Distribution of placebo estimates") ///
    xtitle("Distribution of placebo estimates") ///
    ytitle("Probability density") ///
    legend(off) ///
	xlabel(-1(0.5)2)  // ADD THIS: Adjust range to include 1.19788
	graph export "/Users/pengdewendecarmelmarief.zagre/Desktop/Burkina-Faso /Latex Graphs/placebo_4b.png", as(png) replace
	
	
	