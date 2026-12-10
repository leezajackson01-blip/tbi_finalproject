tbi_rates.html: tbi_rates.Rmd output/table1.rds output/figure1.png
	Rscript -e "rmarkdown::render('tbi_rates.Rmd')"

output/table1.rds: code/01_make_table.R data/raw_data.csv
	Rscript code/01_make_table.R

output/figure1.png: code/02_make_figure.R data/raw_data.csv
	Rscript code/02_make_figure.R

.PHONY: clean
clean:
	rm -f output/* tbi_rates.html
	
.PHONY: install
install:
	Rscript -e "renv::restore(prompt = FALSE)"
	
.PHONY: docker-report
docker-report:
	mkdir -p report
	docker run -v "$$(pwd)/report":/home/rstudio/project/report leezajackson01/tbi_finalproject

.PHONY: docker-report-for-windows
docker-report-for-windows:
	mkdir -p report
	docker run -v "/$$(pwd)/report":/home/rstudio/project/report leezajackson01/tbi_finalproject