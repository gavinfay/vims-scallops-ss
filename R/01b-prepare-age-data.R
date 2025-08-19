### created: 12/5/2023
### updated:

# 01b - PREPARE AGE DATA ####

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
data_files <- list("station", "age_1mm", "age_5mm") 

# read in sheets to list item 
read_files <- map(data_files, ~read_xlsx(here("data", "raw-data", "SMAST_SS3_data.xlsx"), .))

# extract all the list items into their own data frame  
station <- read_files[[1]] %>% 
  janitor::clean_names() %>% 
  mutate(year = as.integer(year))

# # find the number of samples taken each year and in each region
# year_samps <- station |> 
#   group_by(Year, Region) |> 
#   summarise(Nsamps = length(unique(StationID)))


# length_1mm <- read_files[[2]]
# 
# length_5mm <- read_files[[3]]
# # extract the midpoint of the bins and match it to the lower point of the 5 point bin; to be used for joining 
# lenbin5_lo <- data.frame(lenbin_mid_mm = unique(length_5mm$Length),
#                          lenbin_lo = c(seq(0, 170, by = 5), 185, 195))

age_1mm <- read_files[[2]]
age_5mm <- read_files[[3]]

# 
# # convert length from mm to cm 
# # total shells aged at each station 
# group_by(StationID) |> mutate(length(ShellNum))
# # ensure all length bins are observed at each station
# unique(length_1mm$Length)
# c(1:197) # in 1mm bins $len_bin(1:200, 1)
# unique(length_5mm$Length)
# c(2:197) # in 5 mm bins $len_bin(1:200, 5)
# 
# # pivot wider:
# ## ages in columns 
# ## sum(count of unique shells) for each age column 
# 

Lbins <- c(seq(40,165,5))
nlenbins <- length(Lbins)
lenbins <- tibble(length = 1:200,
                  ibin = sapply(length,function(x) max(which(Lbins<x)))) |>
  mutate(ibin = ifelse(ibin==-Inf,1,ibin)) |>
  I()



agecomp <- age_1mm %>% 
  janitor::clean_names() %>% 
  filter(age_method == "R") %>% 
  left_join(station) %>% 
  mutate(length = round(length, 0)) %>% 
  left_join(lenbins) %>% 
  rename(age = resilia) %>% 
  select(year, region, age, ibin, length) %>% 
  na.omit()

nsamp <- agecomp %>% 
  group_by(year, region, ibin) %>% 
  summarize(nsamp = n(), .groups = "drop")
nsamp

a2 <- agecomp %>% 
  mutate(age = as.integer(age)) %>% 
  na.omit() %>% 
  group_by(year, region, age, ibin) %>% 
  summarize(n = n(), .groups = "drop") %>% 
  bind_rows(tibble(year = 2018, region ="GB", age =c(0,15),ibin=NA)) %>% 
  pivot_wider(names_from = age, values_from = n, 
              names_sort = TRUE, values_fill = 0) %>% 
  na.omit() %>% 
  mutate(`13` = 0) %>% 
  relocate(c(`13`), .after = `12`) %>% 
  left_join(nsamp) 

mab_agecomp <- a2 %>% 
  filter(region == "MAB") %>% 
  mutate(month = 7, 
         fleet = 14,
         sex = 0,
         part = 0,
         ageerr = 1, 
         ibin2 = ibin) %>% 
  select(-region) %>% 
  select(year, month, fleet, sex, part, ageerr, ibin, ibin2, nsamp, everything())

gb_agecomp <- a2 %>% 
  filter(region == "GB") %>% 
  mutate(month = 7, 
         fleet = 15,
         sex = 0,
         part = 0,
         ageerr = 1, 
         ibin2 = ibin) %>% 
  select(-region) %>% 
  select(year, month, fleet, sex, part, ageerr, ibin, ibin2, nsamp, everything())

write("# MAB conditional age at length comp", file = "ss_data_bits.out", append = TRUE)
write.table(mab_agecomp, file = "ss_data_bits.out", 
            append = TRUE, 
            col.names = FALSE, 
            row.names = FALSE)


write("# GB conditional age at length comp", file = "ss_data_bits.out", append = TRUE)
write.table(gb_agecomp, file = "ss_data_bits.out", 
            append = TRUE, 
            col.names = FALSE, 
            row.names = FALSE)

saveRDS(agecomp,file = "agecomp_data.rds")
# 
# ## Age Data 
# resilia_age1 <- age_1mm |> 
#   left_join(station, by = "StationID") |> 
#   #filter(AgeMethod == "R") |> 
#   #select(!c(H0:H17, Year.y)) |> 
#   select(!Year.y) |>
#   rename(Age = Resilia, 
#          #lenbin_lo_mm = Length, 
#          Year = Year.x) #|>
#  # mutate(Length = lenbin_lo_mm*0.1) #|> 
#          #Region = ifelse(is.na(Region), paste("GB"), Region)) |>
# 
# resilia_age1 |> 
#   group_by(Year, Region, AgeMethod) |> 
#   summarise(tow = length(unique(StationID)), 
#             samps = length(ShellNum)) |> print(n = 24)
# # some NA's in region
# 
# na_stations <- resilia_age1 |> 
#   filter(is.na(Region)) 
# 
# na_stations |> group_by(StationID) |> summarise(nsamps = length(unique(ShellNum)))
# # years 2019 and 2020 - review final report 
# 
# write.csv(na_stations, here("data", "csv", "na_stations-regions_data.csv"))
# 
# na_stations <- unique(na_stations$StationID)
# 
# station |> filter(StationID %in% na_stations)
# 
# pivot_age1mm <- resilia_age1 |> 
#   pivot_wider(id_cols = c(Year, Region, Length), 
#               names_from = Age, 
#               values_from = StationID, 
#               values_fn = length) |> 
#   mutate(across(4:17, ~replace_na(.,0)), 
#          Fleet = 1,
#          Sex = 0) |> 
#   relocate(c(Fleet, Sex), .after = Region)
# 
# 
# resilia_age1 |> 
#   filter(Year == 2018, Region == "MAB") |> 
#   distinct(StationID)
# 
# # makes conditional age dataframe 
# #include strata (year, region)
# resilia_age1 |>
#   #group_by(StationID) |> 
#   # nest() |> 
#   #filter(StationID == 201803200) |> 
#   #distinct(Length) |> 
#   #arrange(Length) |>
#   #print(n = 24)
#   #group_by(StationID) |>
#   mutate(age_count = 1, 
#          Nsamps = length(unique(ShellNum))) |> 
#   group_by(StationID, Length, Age) |> 
#   summarise(age_len_ct = sum(age_count), .groups = "drop") |> 
#   group_by(StationID)|> 
#   mutate(Nsamps = sum(age_len_ct)) |> #filter(StationID == 201803200) |> #print(n = 24)
#   pivot_wider(id_cols = c(StationID, Length), 
#               names_from = Age, 
#               values_from = age_len_ct, 
#               values_fn = length) |> 
#   #rowwise(ifelse(is.na(), paste(0), )
#   rowwise() |> 
#   mutate(across(`1`:`14`, ~replace_na(0)))
# #if_any(cols = 3:16, ~) 
# #fill = list(Age = paste(0))) |> 
# # mutate(Nsamps = sum(across(StationID)))
# 
# ## 5 mm bins 
# resilia_age5 <- age_5mm |> 
#   left_join(station, by = "StationID") |> 
#   #filter(AgeMethod == "R") |> 
#   #select(!c(H0:H17, Year.y)) |> 
#   rename(Age = Resilia, 
#          #lenbin_mid_mm = interval, 
#          Year = Year.x) #|>
#   #mutate(Length = lenbin_lo_mm*0.1) #|> 
# #Region = ifelse(is.na(Region), paste("GB"), Region)) |>
# 
# resilia_age5 |> 
#   group_by(Year, Region, AgeMethod) |> 
#   summarise(tow = length(unique(StationID)), 
#             samps = length(ShellNum)) |> print(n = 24)
# # some NA's in region
# 
# 

