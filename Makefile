all: report.html

output/brfss_clean.rds: data/brfss2024_project.csv scripts/01_clean_data.R
	mkdir -p output
	Rscript scripts/01_clean_data.R

output/table1.rds: output/brfss_clean.rds scripts/02_table.R
	Rscript scripts/02_table.R

output/figure1.png: output/table1.rds scripts/03_figure.R
	Rscript scripts/03_figure.R

report.html: report.Rmd output/brfss_clean.rds output/table1.rds output/figure1.png
	Rscript -e 'rmarkdown::render("report.Rmd")'

.PHONY: install
install:
	Rscript -e 'renv::restore(prompt = FALSE)'
