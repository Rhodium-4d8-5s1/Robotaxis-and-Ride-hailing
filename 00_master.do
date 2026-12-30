version 16.0
* Start from the extracted RobotaxiStata directory. Use a fresh session.
confirm file "data/Q1.csv"
capture mkdir "log"
capture mkdir "output"
capture log close costrun
log using "log/costs.log", name(costrun) text replace
foreach task in 00_inputs 01_fleet 02_minutes 03_kaplan 04_pickup {
    display "Running do/`task'.do"
    capture noisily do "do/`task'.do"
    local status = _rc
    if `status' != 0 {
        display as error "Stopped in `task'.do with return code `status'"
        log close costrun
        exit `status'
    }
}
display "All cost analyses completed"
log close costrun
