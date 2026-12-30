version 16.0
* Fixed fleet and shift schedule. No firm-level or revenue-based fees in b.
* Input kW is net additional grid-equivalent demand relative to the alternative.
clear
input str15 scenario double net_kw
"unchanged" 0
"half_kw" .5
"one_kw" 1
"two_kw" 2
"draft" .
end
expand 3
bysort scenario: generate double beta=(_n-1)/2
gen double price_kwh=.2616
gen double b=cond(scenario=="draft",.04,net_kw*price_kwh/60)
gen double per_hour=60*b
gen double ten_minutes=10*b
* Rounded Table 15 means, interpolating vehicle minutes for beta=.5.
gen double minutes=23.71+beta*(32.10-23.71)
gen double time_cost=minutes*b
gen double draft_minus_time=minutes*(.04-b)
* Hold original distance costs and all non-time costs fixed for this comparison.
* Table 15 (rounded) excludes incremental pickup distance.
gen double old_ceiling=cond(beta==0,.372,cond(beta==.5,.339,.286))
gen double new_ceiling=old_ceiling+.04-b
gen double psi_same_markup=.1873064+.04-b
assert abs(new_ceiling-psi_same_markup-(old_ceiling-.1873064))<1e-10
assert abs(time_cost-.139956)<1e-8 if scenario=="one_kw" & beta==1
gen double power_equiv_kw=60*b/price_kwh
gen double unexplained_hour=60*(.04-b)
sort beta b
list scenario beta b time_cost new_ceiling if beta==1, noobs
save "output/minutes.dta", replace
export delimited using "output/minutes.csv", replace
* Separately illustrate updated distance coefficient on a 6 km trip, no pickup km.
gen double usd_km=(.39*price_kwh+.06)/1.609344
gen double direct_6km=6*usd_km+time_cost
keep scenario beta minutes b usd_km direct_6km
export delimited using "output/example.csv", replace
