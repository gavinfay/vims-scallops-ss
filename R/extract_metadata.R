library(here)
library(readxl)
library(purrr)
suppressPackageStartupMessages(library(tidyverse))

metadata <- read_xlsx(here("data", "raw-data", "SMAST_SS3_data.xlsx"), sheet = "meta data")

station_meta <- metadata[2:13,] |> #select rows 2-13
  rename(Field = `station tab`, 
         Description = ...2, 
         Comments = ...3)

length1_meta <- metadata[16:18,] |> #select rows 16-18
  rename(Field = `station tab`, 
         Description = ...2, 
         Comments = ...3)


length5_meta <- metadata[21:23,] |> #select rows 21-23
  rename(Field = `station tab`, 
         Description = ...2, 
         Comments = ...3)


age1_meta <- metadata[26:49,] |> #select rows 26-49
  rename(Field = `station tab`, 
         Description = ...2, 
         Comments = ...3)


age5_meta <- metadata[c(26:28, 55:75),] |> #select rows 26-28, and 55-75 to maintain the comment in rows 26 and 27
  rename(Field = `station tab`, 
         Description = ...2, 
         Comments = ...3)

saveRDS(station_meta, here("data", "rds", "station_metadata.rds"))
saveRDS(length1_meta, here("data", "rds", "lengthbin_1mm_metadata.rds"))
saveRDS(length5_meta, here("data", "rds",  "lengthbin_5mm_metadata.rds"))
saveRDS(age1_meta, here("data", "rds", "age_1mmbin_metadata.rds"))
saveRDS(age5_meta, here("data", "rds", "age_5mmbin_metadata.rds"))
