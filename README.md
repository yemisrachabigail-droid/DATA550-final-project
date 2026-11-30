# DATA 550 Final Project

## Project Overview
This project examines the relationship between physical activity and self-reported health among adults using the 2024 BRFSS dataset.

## Repository Organization
- data/: Contains the BRFSS dataset.
- scripts/01_clean_data.R: Cleans and recodes the data.
- scripts/02_table.R: Creates the required summary table.
- scripts/03_figure.R: Creates the required figure.
- output/: Contains the generated data, table, and figure.
- report.Rmd: Contains the final report.
- Makefile: Automates the generation of the final report.

## Required Software and Packages
R, Make, Pandoc, tidyverse, rmarkdown, and knitr.

## How to Generate the Final Report
Open the terminal in the project directory and run:

```bash
make
```

The final report will be generated as report.html.
The report includes an introduction, data cleaning description, summary table, figure, and conclusion.

## Data Source
CDC Behavioral Risk Factor Surveillance System (BRFSS), 2024.

The included dataset contains the two variables needed for this analysis: EXERANY2 and GENHLTH.

## Reproducing the Package Environment
 
This project uses renv to manage R package dependencies. 
The renv.lock file records the package versions used to create the report.
 
To restore the package environment, open the terminal in the project directory and run:
 
```bash
make install
```
 
Alternatively, run the following command in the R console:
 
```r
renv::restore()
```
 
After restoring the packages, generate the final report by running:
 
```bash
make
```
