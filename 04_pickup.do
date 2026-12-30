version 16.0
use "output/operations.dta", clear
expand 6
bysort quarter: gen byte cell=_n-1
gen double pickup_fraction=floor(cell/2)/2
gen double usd_min=.04*mod(cell,2)
gen double usd_km=(.39*.2616+.06)/1.609344
gen double occupied_km=1.609344*totalvmtperiod3/totaltrips
gen double incremental_pickup_km=pickup_fraction*pickup_km
gen double distance_cost_trip=usd_km*(occupied_km+incremental_pickup_km)
gen double example_6km_30min=usd_km*(6+incremental_pickup_km)+30*usd_min
keep period quarter pickup_fraction usd_min usd_km occupied_km incremental_pickup_km distance_cost_trip example_6km_30min
isid quarter pickup_fraction usd_min, sort
assert _N==30
assert abs(example_6km_30min-1.92674850)<1e-6 if quarter==1 & pickup_fraction==1 & usd_min==.04
list if quarter==1, noobs
save "output/incremental.dta", replace
export delimited using "output/incremental.csv", replace
