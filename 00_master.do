version 16.0
* Run from the extracted RobotaxiStata folder in a fresh session.
set more off
set linesize 120
capture mkdir "log"
capture mkdir "output"
capture log close costrun
capture log close costsummary
log using "log/costs.log", name(costrun) text replace
log using "log/results.log", name(costsummary) text replace
display "Robotaxi costs | 2025 California | started $S_DATE $S_TIME | Stata " c(stata_version)
foreach task in 00_inputs 01_fleet 02_minutes 03_kaplan 04_pickup {
    display "Running do/`task'.do"
    log off costsummary
    capture noisily do "do/`task'.do"
    local status = _rc
    log on costsummary
    if `status' != 0 {
        display as error "FAILED in `task'.do, r(`status'). See log/costs.log for details."
        log close costsummary
        log close costrun
        exit `status'
    }
    display "PASS  `task'"
}
capture noisily do "do/05_results.do"
local status = _rc
if `status' != 0 {
    display as error "FAILED in 05_results.do, r(`status'). See log/costs.log."
}
else {
    display "SUCCESS  All cost analyses completed $S_DATE $S_TIME"
}
log close costsummary
log close costrun
if `status' != 0 exit `status'
