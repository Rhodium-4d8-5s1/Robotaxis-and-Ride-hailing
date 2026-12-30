version 16.0
* Fixed-input calibration and one-at-a-time sensitivity, USD per California trip.
use "output/monthly.dta", clear
isid month, sort
assert _N==12 & month==_n
generate byte quarter=ceil(month/3)
preserve
collapse (sum) totaltrips totalvmtperiod1 totalvmtperiod2 totalvmtperiod3, by(quarter)
tempfile q
save "`q'", replace
restore
collapse (sum) totaltrips totalvmtperiod1 totalvmtperiod2 totalvmtperiod3
gen byte quarter=0
append using "`q'"
assert totaltrips==10477651 if quarter==0
label variable quarter "0 = annual, 1 to 4 = quarters"
gen double miles=totalvmtperiod1+totalvmtperiod2+totalvmtperiod3
gen double mi_trip=miles/totaltrips
gen double occupied=totalvmtperiod3/miles
gen double pickup_km=1.609344*totalvmtperiod2/totaltrips
gen str4 period=cond(quarter==0,"2025","Q"+string(quarter))
gen double reposition_mi_trip=totalvmtperiod1/totaltrips
gen double pickup_mi_trip=totalvmtperiod2/totaltrips
gen double occupied_mi_trip=totalvmtperiod3/totaltrips
assert abs(mi_trip-6.36334569)<1e-7 if quarter==0
save "output/operations.dta", replace
export delimited using "output/operations.csv", replace
expand 9
bysort quarter: gen byte scenario=_n
gen double price=cond(scenario==2,140000,cond(scenario==3,150000,145000))
gen double miles_year=cond(scenario==4,50000,cond(scenario==5,80000,65000))
gen double staffing=cond(scenario==6,.75,cond(scenario==7,1.25,1))
gen double life=cond(scenario==8,4,cond(scenario==9,6,5))
* Kaplan loan payments spread over service life, integrated price includes AV kit.
gen double capital=price*(.07/12)*36/(1-(1+.07/12)^(-36))/life/miles_year*mi_trip
gen double labor=365*8*(2+1.59)*(19/16+21/6+19/16+29/80)*staffing/miles_year*mi_trip
gen double insurance=682*12/miles_year*mi_trip
gen double electricity=.39*.2616*mi_trip
gen double maintenance=.06*mi_trip
gen double admin=.05*mi_trip
gen double subtotal=capital+labor+insurance+electricity+maintenance+admin
gen double subtotal_mile=subtotal/mi_trip
assert abs(subtotal-11.70735331)<1e-6 if quarter==0 & scenario==1
list quarter scenario subtotal if scenario==1, noobs
export delimited using "output/average.csv", replace
save "output/fleet.dta", replace
export delimited using "output/fleet.csv", replace
