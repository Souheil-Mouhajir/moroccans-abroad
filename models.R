# The same gravity models in R, as a second check on the Python results.
# Run this file from the main folder of the project.
library(sandwich)
library(lmtest)

# 1. Moroccans abroad, one model for each year
moroccans <- read.csv("data/moroccans_abroad.csv")
moroccans <- moroccans[moroccans$people > 0, ]
formula <- log(people) ~ log(distance_km) + log(population) + log(income) + language
for (year in unique(moroccans$year)) {
  model <- lm(formula, data = moroccans[moroccans$year == year, ])
  cat(year, "countries:", nobs(model), "distance:", round(coef(model)[2], 3), "R2:", round(summary(model)$r.squared, 3), "\n")
}
# the last model is 2024, with robust errors
print(coeftest(model, vcov = vcovHC(model, type = "HC1")))

# 2. every route in the world, one model for each year
# factor() gives each country of origin and each country of residence its own level
routes <- read.csv("data/world_routes.csv")
for (year in c(1990, 1995, 2000, 2005, 2010, 2015, 2020, 2024)) {
  routes$people <- routes[[paste0("people", year)]]
  known <- routes[routes$people > 0, ]
  model <- lm(log(people) ~ log(distance_km) + border + language + factor(origin) + factor(home), data = known)
  b <- round(coef(model)[2:4], 3)
  cat(year, "routes:", nobs(model), "distance:", b[1], "border:", b[2], "language:", b[3], "R2:", round(summary(model)$r.squared, 3), "\n")
}
