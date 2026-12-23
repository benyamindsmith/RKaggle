# csv 
canadian_prime_ministers <- get_dataset("benjaminsmith/canadian-prime-ministers")
# tsv 
arabic_twitter <- get_dataset("mksaad/arabic-sentiment-twitter-corpus")
# xlsx
hr_data <- get_dataset("kmldas/hr-employee-data-descriptive-analytics")
# json
iris_json <- get_dataset("rtatman/iris-dataset-json-version")
# rds
br_pop_2019<-get_dataset("ianfukushima/br-pop-2019")
# parquet
iris_datasets<-get_dataset("gpreda/iris-dataset")
#ods
new_houses <- get_dataset("nm8883/new-houses-built-each-year-in-england")

# competitions (needs KAGGLE_USERNAME / KAGGLE_KEY set and the competition joined)
file_list <- list_competition_files("nfl-big-data-bowl-2027")
bdb <- get_competition("nfl-big-data-bowl-2027")
bdb <- get_competition("nfl-big-data-bowl-2027", path = "./bdb")