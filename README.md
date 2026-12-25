# Moroccans abroad, 1990 to 2024

Spain now has more people from Morocco than France: 1,088,408 against 1,066,129 in 2024. This project maps where Moroccans live in 59 countries, compares them with Algerians and Tunisians, and tests what explains the pattern.

**[Open the map](https://souheil-mouhajir.github.io/moroccans-abroad/)**

![Moroccans abroad in 1990, 2000, 2010 and 2024](figures/four-years.png)

## What it found

- The number of Moroccans abroad went from 1.3 million in 1990 to 3.6 million in 2024.
- France has 79 percent of Algerians abroad, 62 percent of Tunisians abroad and 29 percent of Moroccans abroad.
- Women are 78 percent of Moroccans in Türkiye and 42 percent in Spain.
- Distance, population, income and a shared official language explain 62 percent of the differences between 55 countries in 2024.
- The effect of distance was -1.35 in 1990 and is -2.08 in 2024. The ranges overlap, so distance matters at least as much as before.

## Files

| File | What it does |
| --- | --- |
| `1_prepare.py` | Reads the UN and World Bank files and measures distances between capitals |
| `2_map.py` | Projects the borders on a map centred on Rabat |
| `3_model.py` | Runs the gravity model for each year |
| `4_figures.py` | Draws the still maps |
| `gravity.do` | The same models for Stata |
| `data/moroccans_abroad.csv` | One row for each country and year, with men, women, distance, population and income |
| `data/maghreb_abroad.csv` | The same table for Morocco, Algeria and Tunisia |

To run it again: `pip install -r requirements.txt`, then the four Python files in order.

The published results come from the Python version.

## Limits

- The figures count people living in a country, not trips made each year.
- The UN gives no separate figure for Moroccans in the United States, the United Kingdom or Algeria.
- Some 2024 values are UN estimates, and the gap between Spain and France is about 22,000 people.
- The maps use the version of Natural Earth that follows Morocco's official borders, including Western Sahara. The UN lists Western Sahara as a separate territory.

## Sources

- United Nations, Department of Economic and Social Affairs, Population Division (2024). *International Migrant Stock 2024*. License CC BY 3.0 IGO.
- World Bank, World Development Indicators: `NY.GDP.PCAP.PP.KD` and `SP.POP.TOTL`. License CC BY 4.0.
- Natural Earth, borders and capitals. Public domain.
- Alegreya Sans by Juan Pablo del Peral. SIL Open Font License.
