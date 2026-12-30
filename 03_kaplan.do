version 16.0
* Cost-relevant inputs from Kaplan et al. AV baseline, 1_functions.R and 2_inputs.R.
* First row uses fixed inputs. Remaining rows are independent simulated draws.
clear
set seed 20251231
set obs 10001
gen long draw=_n-1
gen double annualmi=cond(draw==0,65000,rnormal(65000,1000))
gen double overhead=cond(draw==0,1.59,rnormal(1.59,.1))
gen double wagesum=0
local wages 19 21 19 29
local cluster 16 6 16 80
forvalues k=1/4 {
    local w : word `k' of `wages'
    local n : word `k' of `cluster'
    replace wagesum=wagesum+cond(draw==0,`w'/`n',rnormal(`w',1)/rnormal(`n',1))
}
gen double labor=365*8*(2+overhead)*wagesum/annualmi
gen double finance=(.07/12)*36/(1-(1+.07/12)^(-36))/annualmi
gen double vehicle=finance*cond(draw==0,28000,rnormal(28000,300))/cond(draw==0,5,rnormal(5,.5))
gen double technology=finance*150000/cond(draw==0,5,rnormal(5,.5))
gen double insurance=12*cond(draw==0,682,rnormal(682,10))/annualmi
gen double license=(250+12*(98+22)+100)/annualmi
gen double energy=cond(draw==0,3.829,rnormal(3.829,.3))/cond(draw==0,45,rnormal(45,3))
gen double maintenance=cond(draw==0,.06,rnormal(.06,.01))
gen double admin=.05
gen double cleaning=0
gen double total=vehicle+technology+labor+insurance+license+energy+maintenance+admin+cleaning
assert !missing(total)
assert abs(total-1.9632820018528974)<1e-8 if draw==0
summarize total if draw>0
assert r(N)==10000
save "output/kaplan_draws.dta", replace
tempname result
tempfile tab
postfile `result' str20 category double point simulation sd using "`tab'", replace
foreach v in vehicle technology labor insurance license energy maintenance admin cleaning total {
    quietly summarize `v' if draw>0
    post `result' ("`v'") (`v'[1]) (r(mean)) (r(sd))
}
postclose `result'
use "`tab'", clear
list, noobs
save "output/replication.dta", replace
export delimited using "output/replication.csv", replace
