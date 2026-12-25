* What decides how many people move from one country to another?
* Every route in the world, 1990 to 2024. Run this file from the main folder.
* It uses only commands that come with Stata.
clear all
capture log close
log using "world.log", replace text
import delimited "data/world_routes.csv", varnames(1)
generate ln_distance = ln(distance_km)
label variable ln_distance "Distance between capitals (log)"
label variable border      "The two countries share a border"
label variable language    "The two countries share an official language"
summarize distance_km border language people2024

* one model for each year
* absorb(origin) and i.home give each country its own level
foreach y in 1990 1995 2000 2005 2010 2015 2020 2024 {
    generate ln_people`y' = ln(people`y')
    quietly areg ln_people`y' ln_distance border language i.home, absorb(origin) vce(cluster origin)
    estimates store y`y'
}
estimates table y1990 y1995 y2000 y2005, keep(ln_distance border language) b(%9.3f) se(%9.3f) stats(N r2)
estimates table y2010 y2015 y2020 y2024, keep(ln_distance border language) b(%9.3f) se(%9.3f) stats(N r2)

* how many times more people when there is a border or a shared language
estimates restore y2024
display "border:   " exp(_b[border])
display "language: " exp(_b[language])
log close
