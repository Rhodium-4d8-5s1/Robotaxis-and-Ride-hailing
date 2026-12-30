version 16.0
display "1. CPUC operations | occupied is the share of miles carrying passengers"
quietly use "output/operations.dta", clear
assert _N==5
format totaltrips miles %14.0fc
format mi_trip occupied pickup_km %9.5f
list period totaltrips miles occupied mi_trip pickup_km, noobs clean

display "2. EV modeled subtotal in USD per completed trip, excluding unallocated costs"
quietly use "output/fleet.dta", clear
assert _N==45
format capital labor insurance electricity maintenance admin subtotal subtotal_mile %9.4f
list period capital labor insurance electricity maintenance admin subtotal if scenario==1, noobs clean
display "Annual sensitivity | price in USD, staffing multiplier, life in years"
list scenario price miles_year staffing life subtotal subtotal_mile if quarter==0, noobs clean

display "3. Time sensitivity | b and ceiling in USD/minute, time_cost in USD/trip"
quietly use "output/minutes.dta", clear
assert _N==15
format b time_cost new_ceiling psi_same_markup %10.6f
list scenario beta minutes b time_cost new_ceiling psi_same_markup, noobs clean

display "4. Kaplan AV baseline | USD/vehicle mile | 10,000 draws, seed 20251231"
quietly use "output/replication.dta", clear
assert _N==10
format point simulation sd %10.6f
list category point simulation sd, noobs clean

display "5. Pickup sensitivity | USD for 6 km and 30 minutes, annual and Q1"
quietly use "output/incremental.dta", clear
assert _N==30
format incremental_pickup_km distance_cost_trip example_6km_30min %10.5f
list period pickup_fraction usd_min incremental_pickup_km distance_cost_trip example_6km_30min if quarter<=1, noobs clean
