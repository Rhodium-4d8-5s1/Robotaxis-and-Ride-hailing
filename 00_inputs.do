version 16.0
tempfile combined
forvalues q=1/4 {
    import delimited using "data/Q`q'.csv", clear varnames(1) case(lower) stringcols(_all)
    keep year month totaltrips totalvmtperiod1 totalvmtperiod2 totalvmtperiod3
    foreach v in year month totaltrips totalvmtperiod1 totalvmtperiod2 totalvmtperiod3 {
        gen double num=real(subinstr(`v',",","",.))
        assert !missing(num)
        drop `v'
        rename num `v'
    }
    assert year==2025 & ceil(month/3)==`q'
    if `q'>1 {
        append using "`combined'"
    }
    save "`combined'", replace
}
isid month, sort
assert _N==12 & month==_n
drop year
save "output/monthly.dta", replace
export delimited using "output/monthly.csv", replace
