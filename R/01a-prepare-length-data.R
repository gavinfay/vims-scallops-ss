### created: 12/5/2023
### updated:

# 01a - PREPARE LENGTH DATA ####

## OBJECTIVE ####
# read in excel sheets of length and age data 
# data wrangle to make it SS-DL tool ready 
# 

### LOAD PACKAGES ####
library(here)
library(readxl)
library(purrr)
suppressPackageStartupMessages(library(tidyverse))

### LOAD DATA ####
# create list object of sheet names 
data_files <- list("station", "length_1mm", "length_5mm") 

# read in sheets to list item 
read_files <- map(data_files, ~read_xlsx(here("data", "raw-data", "SMAST_SS3_data.xlsx"), .))

### DATA WRANGLE ####
# extract all the list items into their own data frame  
# station
station <- read_files[[1]] %>% 
  janitor::clean_names()

# find the number of samples taken each year and in each region
year_samps <- station |> 
  group_by(year, region) |> 
  summarise(nsamp = length(unique(station_id)), .groups = "drop") 

# # average number of samples over years
# year_samps |> 
#   #group_by(Region) |> 
#   summarise(mean(Nsamps))


# year_samps <- year_samps %>% 
#   janitor::clean_names() %>% 
#   rename(nsamp = "nsamps")

#
Lbins <- c(seq(40,165,5))
nlenbins <- length(Lbins)
lenbins <- tibble(length = 1:200,
                  ibin = sapply(length,function(x) max(which(Lbins<x)))) |>
  mutate(ibin = ifelse(ibin==-Inf,1,ibin)) |>
  I()


# length and catch data in 1 mm bins 
length_1mm <- read_files[[2]] %>% 
  janitor::clean_names() %>%
  mutate(length = round(length,0)) %>% 
  left_join(lenbins)

# # length and catch data in 4 mm bins 
# length_5mm <- read_files[[3]]
# 
# # extract the midpoint of the bins and match it to the lower point of the 5 mm bin; to be used for joining later 
# lenbin5_lo <- data.frame(lenbin_mid_mm = unique(length_5mm$Length),
#                          lenbin_lo = c(seq(0, 170, by = 5), 185, 195))

#age_1mm <- read_files[[4]]
#age_5mm <- read_files[[5]]

# meta data file 
#metadata <- read_files[[6]]


## CREATE LENGTH DATAFRAMES ####
### 1 mm bins ####
length_1mm <- length_1mm |> 
  left_join(station) |> #, by = "StationID") |> 
  #rename(lenbin_lo_mm = Length) |>
  #mutate(Length = lenbin_lo_mm*0.1)
  I()

# 
# length_1mm |> 
#   group_by(Year, Region,Length) |> 
#   summarise(nobs = length(unique(StationID)))
# 
# length_1mm |>  
#   group_by(Year, Region) |>
#   summarise(total = sum(Number)) 
length_wide <- length_1mm %>% 
  select(number, ibin, year, region) %>% 
  group_by(ibin, year, region) %>% 
  summarize(number = round(sum(number),digits=3), .groups = "drop") %>% 
  pivot_wider(names_from = ibin,
              values_from = number,
              values_fill = 0)


mab_lencomp <- length_wide %>% 
  filter(region == "MAB") %>% 
  left_join(year_samps) %>% 
  mutate(year = as.integer(year),
         month = 7,
         fleet = 14,
         sex = 0, 
         part = 0
         ) %>% 
  select(-region) %>% 
  select(year, month, fleet, sex, part, nsamp, everything())

gb_lencomp <- length_wide %>% 
  filter(region == "GB") %>% 
  left_join(year_samps) %>% 
  mutate(year = as.integer(year),
         month = 7,
         fleet = 15,  #might need to be another fleet number for the GB model
         sex = 0, 
         part = 0
  ) %>% 
  select(-region) %>% 
  select(year, month, fleet, sex, part, nsamp, everything())

write("# MAB length comp", file = "ss_data_bits.out")
write.table(mab_lencomp, file = "ss_data_bits.out", 
            append = TRUE, 
            col.names = FALSE, 
            row.names = FALSE)

write("# GB length comp", file = "ss_data_bits.out", append = TRUE)
write.table(gb_lencomp, file = "ss_data_bits.out", 
            append = TRUE, 
            col.names = FALSE, 
            row.names = FALSE)


# pivot_1mm <- length_1mm |> 
#   pivot_wider(id_cols = c(Year, Region), 
#               names_from = Length, 
#               values_from = Number, 
#               values_fn = sum) |> 
#   mutate(across(3:175, ~replace_na(.,0)), 
#          Fleet = 1,
#          Sex = 0) |> 
#   relocate(c(Fleet, Sex), .after = Region)
# 
# ### 5 mm bins ####
# length_5mm <- length_5mm |> 
#   left_join(station, by = "StationID") |> 
#   rename(lenbin_mid_mm = Length) |> 
#   left_join(lenbin5_lo, by = "lenbin_mid_mm") |> 
#   mutate(Length = lenbin_lo*0.1)
# 
# length_5mm |> 
#   group_by(Year, Region,Length) |> 
#   summarise(nobs = length(unique(StationID)))
# 
# length_5mm |>  
#   group_by(Year, Region) |>
#   summarise(total = sum(Number)) 
# 
# pivot_5mm <- length_5mm |> 
#   pivot_wider(id_cols = c(Year, Region), 
#               names_from = Length, 
#               values_from = Number, 
#               values_fn = sum) |> 
#   mutate(across(3:39, ~replace_na(.,0)), 
#          Fleet = 1, 
#          Sex = 0) |> 
#   relocate(c(Fleet, Sex), .after = Region)
# 
# 
# ### ADD NSAMPS #### 
# # same value 
# constantNsamps_1mm <- pivot_1mm |> 
#   mutate(Nsamps = 360) |> 
#   relocate(Nsamps, .after = Sex)
# 
# constantNsamps_5mm <- pivot_5mm |> 
#   mutate(Nsamps = 360) |> 
#   relocate(Nsamps, .after = Sex)
# 
# # effective sample size 
# effectNsamps_1mm <- pivot_1mm |> 
#   left_join(year_samps, by = c("Year", "Region")) |> 
#   relocate(Nsamps, .after = Sex)
# 
# effectNsamps_5mm <- pivot_5mm |> 
#   left_join(year_samps, by = c("Year", "Region")) |> 
#   relocate(Nsamps, .after = Sex)
# 
# 
# # sum of observations
# sumNsamps_1mm <- pivot_1mm |> 
#   mutate(Nsamps = rowSums(across(5:177))) |> 
#   relocate(Nsamps, .after = Sex)
# 
# sumNsamps_5mm <- pivot_5mm |> 
#   mutate(Nsamps = rowSums(across(5:41))) |> 
#   relocate(Nsamps, .after = Sex)
# 
# ## SAVE DATA ####
# saveRDS(constantNsamps_1mm, here("data", "rds", "length-data", "length_1mm_constantNsamps.rds"))
# saveRDS(constantNsamps_5mm, here("data","rds", "length-data", "length_5mm_constantNsamps.rds"))
# saveRDS(effectNsamps_1mm, here("data", "rds", "length-data", "length_1mm_effectiveNsamps.rds"))
# saveRDS(effectNsamps_5mm, here("data", "rds", "length-data", "length_5mm_effectiveNsamps.rds"))
# saveRDS(sumNsamps_1mm, here("data", "rds", "length-data", "length_1mm_SumObs.rds"))
# saveRDS(sumNsamps_5mm, here("data", "rds", "length-data", "length_5mm_SumObs.rds"))
# 
# write_csv(constantNsamps_1mm, here("data", "csv", "length-data", "length_1mm_constantNsamps.csv"))
# write_csv(constantNsamps_5mm, here("data", "csv", "length-data", "length_5mm_constantNsamps.csv"))
# write_csv(effectNsamps_1mm, here("data", "csv", "length-data", "length_1mm_effectiveNsamps.csv"))
# write_csv(effectNsamps_5mm, here("data", "csv", "length-data", "length_5mm_effectiveNsamps.csv"))
# write_csv(sumNsamps_1mm, here("data", "csv", "length-data", "length_1mm_SumObs.csv"))
# write_csv(sumNsamps_5mm, here("data", "csv", "length-data", "length_5mm_SumObs.csv"))

# Age Comps 

ltemp <- mab_lencomp %>% 
  pivot_longer(cols = -(1:6), names_to = "ibin", values_to = "n_len") %>% 
  mutate(ibin = as.integer(ibin)) 
atemp2 <- mab_agecomp %>% 
  pivot_longer(cols = -(1:9), names_to = "age", values_to = "n_ages") %>% 
  mutate(age = as.integer(age)) %>% 
  select(-nsamp) %>% 
  group_by(year, month, fleet, ibin) %>% 
  mutate(age_prop = n_ages / sum(n_ages), .groups = "drop") %>% 
  left_join(ltemp) %>% 
  mutate(n2 = n_len * age_prop) %>% 
  group_by(year, month, fleet, sex, part, ageerr, nsamp, age) %>% 
  summarize(n2 = sum(n2)) %>% 
  pivot_wider(names_from = age, values_from = n2, 
              names_sort = TRUE, values_fill = 0) %>% 
  mutate(fleet = fleet*-1, ibin1 = 1, ibin2 = 26) %>% 
  relocate(c(ibin1, ibin2), .after = ageerr)
atemp2

write("# GHOST MAB age comps", file = "ss_data_bits.out", append = TRUE)
write.table(atemp2, file = "ss_data_bits.out", 
            append = TRUE, 
            col.names = FALSE, 
            row.names = FALSE)

ltemp <- gb_lencomp %>% 
  pivot_longer(cols = -(1:6), names_to = "ibin", values_to = "n_len") %>% 
  mutate(ibin = as.integer(ibin),
         year = as.integer(year)) 
atemp2 <- gb_agecomp %>% 
  pivot_longer(cols = -(1:9), names_to = "age", values_to = "n_ages") %>% 
  mutate(age = as.integer(age)) %>% 
  select(-nsamp) %>% 
  group_by(year, month, fleet, ibin) %>% 
  mutate(age_prop = n_ages / sum(n_ages)) %>% 
  left_join(ltemp) %>% 
  mutate(n2 = n_len * age_prop) %>% 
  group_by(year, month, fleet, sex, part, ageerr, nsamp, age) %>% 
  summarize(n2 = sum(n2)) %>% 
  pivot_wider(names_from = age, values_from = n2, 
              names_sort = TRUE, values_fill = 0) %>% 
  mutate(fleet = fleet*-1, ibin1 = 1, ibin2 = 26) %>% 
  relocate(c(ibin1, ibin2), .after = ageerr)
atemp2

write("# GHOST GB marginal age comps", file = "ss_data_bits.out", append = TRUE)
write.table(atemp2, file = "ss_data_bits.out", 
            append = TRUE, 
            col.names = FALSE, 
            row.names = FALSE)




