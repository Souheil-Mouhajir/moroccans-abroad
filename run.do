* Downloads the data and runs both Stata files. In Stata, type this one line:
* do https://souheil-mouhajir.github.io/moroccans-abroad/run.do
cd "`c(tmpdir)'"
capture mkdir data
copy "https://souheil-mouhajir.github.io/moroccans-abroad/data/moroccans_abroad.csv" "data/moroccans_abroad.csv", replace
copy "https://souheil-mouhajir.github.io/moroccans-abroad/data/world_routes.csv" "data/world_routes.csv", replace
copy "https://souheil-mouhajir.github.io/moroccans-abroad/gravity.do" "gravity.do", replace
copy "https://souheil-mouhajir.github.io/moroccans-abroad/world.do" "world.do", replace
do gravity.do
do world.do
