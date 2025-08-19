#scallop age-structured-model for MAB using VIMS age at length data
#built from files initially put together by Larry Jacobson
#Angelia Miller, Gavin Fay
#last modified 2024-09-29
#V3.30.14.08-safe;_2019_12_02;_Stock_Synthesis_by_Richard_Methot_(NOAA)_using_ADMB_12.0
#Stock Synthesis (SS) is a work of the U.S. Government and is not subject to copyright protection in the United States.
#Foreign copyrights may apply. See copyright.txt for more information.
#_user_support_available_at:NMFS.Stock.Synthesis@noaa.gov
#_user_info_available_at:https://vlab.ncep.noaa.gov/group/stock-synthesis
#C growth parameters are estimated
#C spawner-recruitment bias adjustment Not tuned For optimality
#C Converting simple exampleto MAB scallops-LDJ 6/12/2020
#_data_and_control_files: mab_data.ss // mab_control.ss
0  # 0 means do not read wtatage.ss; 1 means read and use wtatage.ss and also read and use growth parameters
1  #_N_Growth_Patterns (Growth Patterns, Morphs, Bio Patterns, GP are terms used interchangeably in SS)
1 #_N_platoons_Within_GrowthPattern 
#_Cond 1 #_Platoon_between/within_stdev_ratio (no read if N_platoons=1)
#_Cond  1 #vector_platoon_dist_(-1_in_first_val_gives_normal_approx)
#
4 # recr_dist_method for parameters:  2=main effects for GP, Area, Settle timing; 3=each Settle entity; 4=none (only when N_GP*Nsettle*pop==1)
1 # not yet implemented; Future usage: Spawner-Recruitment: 1=global; 2=by area
1 #  number of recruitment settlement assignments 
0 # unused option
#GPattern month  area  age (for each settlement assignment)
# 1 5 1 0
1 1 1 0
#
#_Cond 0 # N_movement_definitions goes here if Nareas > 1
#_Cond 1.0 # first age that moves (real age at begin of season, not integer) also cond on do_migration>0
#_Cond 1 1 1 2 4 10 # example move definition for seas=1, morph=1, source=1 dest=2, age1=4, age2=10
#
1 #_Nblock_Patterns
 3 #_blocks_per_pattern 
# begin and end years of blocks
 1975 1997 1998 2001 2002 2004
#
# controls for all timevary parameters 
1 #_env/block/dev_adjust_method for all time-vary parms (1=warn relative to base parm bounds; 3=no bound check)
#
# AUTOGEN
 1 0 0 0 1 # autogen: 1st element for biology, 2nd for SR, 3rd for Q, 4th reserved, 5th for selex
# where: 0 = autogen time-varying parms of this category; 1 = read each time-varying parm line; 2 = read then autogen if parm min==-12345
#
#_Available timevary codes
#_Block types: 0: P_block=P_base*exp(TVP); 1: P_block=P_base+TVP; 2: P_block=TVP; 3: P_block=P_block(-1) + TVP
#_Block_trends: -1: trend bounded by base parm min-max and parms in transformed units (beware); -2: endtrend and infl_year direct values; -3: end and infl as fraction of base range
#_EnvLinks:  1: P(y)=P_base*exp(TVP*env(y));  2: P(y)=P_base+TVP*env(y);  3: null;  4: P(y)=2.0/(1.0+exp(-TVP1*env(y) - TVP2))
#_DevLinks:  1: P(y)*=exp(dev(y)*dev_se;  2: P(y)+=dev(y)*dev_se;  3: random walk;  4: zero-reverting random walk with rho;  21-24 keep last dev for rest of years
#
#_Prior_codes:  0=none; 6=normal; 1=symmetric beta; 2=CASAL's beta; 3=lognormal; 4=lognormal with biascorr; 5=gamma
#
# setup for M, growth, maturity, fecundity, recruitment distibution, movement 
#
0 #1 #_natM_type:_0=1Parm; 1=N_breakpoints;_2=Lorenzen;_3=agespecific;_4=agespec_withseasinterpolate
#2 #_N_breakpoints
# 1.8 3.7 # age(real) at M breakpoints
#
1 # GrowthModel: 1=vonBert with L1&L2; 2=Richards with L1&L2; 3=age_specific_K_incr; 4=age_specific_K_decr; 5=age_specific_K_each; 6=NA; 7=NA; 8=growth cessation
0.25 #_Age(post-settlement)_for_L1;linear growth below this
999 #_Growth_Age_for_L2 (999 to use as Linf)
-999 #_exponential decay for growth above maxage (value should approx initial Z; -999 replicates 3.24; -998 to not allow growth above maxage)
0  #_placeholder for future growth feature
#
0 #_SD_add_to_LAA (set to 0.1 for SS2 V1.x compatibility)
0 #_CV_Growth_Pattern:  0 CV=f(LAA); 1 CV=F(A); 2 SD=F(LAA); 3 SD=F(A); 4 logSD=F(A)
#
1 #_maturity_option:  1=length logistic; 2=age logistic; 3=read age-maturity matrix by growth_pattern; 4=read age-fecundity; 5=disabled; 6=read length-maturity
0 #_First_Mature_Age
1 #_fecundity option:(1)eggs=Wt*(a+b*Wt);(2)eggs=a*L^b;(3)eggs=a*Wt^b; (4)eggs=a+b*L; (5)eggs=a+b*W
0 #_hermaphroditism option:  0=none; 1=female-to-male age-specific fxn; -1=male-to-female age-specific fxn
1 #_parameter_offset_approach (1=none, 2= M, G, CV_G as offset from female-GP1, 3=like SS2 V1.x)
#
#_growth_parms
#_ LO HI INIT PRIOR PR_SD PR_type PHASE env_var&link dev_link dev_minyr dev_maxyr dev_PH Block Block_Fxn
# Sex: 1  BioPattern: 1  NatMort
 0.05 1 0.4 0.1 0.8 0 -3 0 1 1965 2021 5 0 0 # NatM_p_1_Fem_GP_1 
# 0.05 1 0.4 0.1 0.8 0 -3 0 0 0 0 0 0 0 # NatM_p_1_Fem_GP_1 
 #0.05 0.5 0.4 0.1 0.8 0 -3 0 0 0 0 0 0 0 # NatM_p_2_Fem_GP_1 
# Sex: 1  BioPattern: 1  Growth
0.01 15 8 0.2 0.5 0 2 0 0 0 0 0 0 0 # L_at_Amin_Fem_GP_1
#0.01 10 2 0.2 0.5 0 2 0 1 1965 2021 6 0 0 # L_at_Amin_Fem_GP_1
5 200 13.7 13.3 2 0 3 0 0 0 0 0 0 0 # L_at_Amax_Fem_GP_1
#5 200 13.7 13.3 2 0 3 0 1 1965 2021 7 0 0 # L_at_Amax_Fem_GP_1
0.2 0.7 0.57 0.56 0.8 0 4 0 0 0 0 0 0 0 # VonBert_K_Fem_GP_1
0.05 0.6 0.187468 0.1 0.8 0 3 0 0 0 0 0 0 0 # CV_young_Fem_GP_1
0.05 0.6 0.0980539 0.1 0.8 0 3 0 0 0 0 0 0 0 # CV_old_Fem_GP_1
# Sex: 1  BioPattern: 1  WtLen
 1e-005 0.0001 4.3692e-005 4.3692e-005 1e-007 0 -3 0 0 0 0 0 0 0 # Wtlen_1_Fem_GP_1
 2 3 2.632 2.632 0.8 0 -3 0 0 0 0 0 0 0 # Wtlen_2_Fem_GP_1
# Sex: 1  BioPattern: 1  Maturity&Fecundity
 5 6 5.5 5.5 0.8 0 -3 0 0 0 0 0 0 0 # Mat50%_Fem_GP_1
 -3 3 -1 -0.25 0.8 0 -3 0 0 0 0 0 0 0 # Mat_slope_Fem_GP_1
 -3 3 1 1 0.8 0 -3 0 0 0 0 0 0 0 # Eggs/kg_inter_Fem_GP_1
 -3 3 0 0 0.8 0 -3 0 0 0 0 0 0 0 # Eggs/kg_slope_wt_Fem_GP_1
# Hermaphroditism
#  Recruitment Distribution  
#  Cohort growth dev base
 0.1 10 1 1 1 0 -1 0 0 0 0 0 0 0 # CohortGrowDev
# 0.1 10 1 1 1 0 -1 0 1 1965 2018 6 0 0 # CohortGrowDev
#  Movement
#  Age Error from parameters
#  catch multiplier
#  fraction female, by GP
 1e-006 0.999999 0.5 0.5 0.5 0 -99 0 0 0 0 0 0 0 # FracFemale_GP_1
#
# timevary MG parameters 
#_ LO HI INIT PRIOR PR_SD PR_type  PHASE
# info on dev vectors created for MGparms are reported with other devs after tag parameter section 
0.0001  2   0.2 0 0 0   -5  #   RecrDist_GP_1_area_1_month_10_dev_se
-0.99   0.99    0   0   0 0   -6  #   RecrDist_GP_1_area_1_month_10_dev_autocorr
#0.0001  2   0.2 0 0 0   -5  #   RecrDist_GP_1_area_1_month_10_dev_se
#-0.99   0.99    0   0   0 0   -6  #   RecrDist_GP_1_area_1_month_10_dev_autocorr
#0.0001  2   0.2 0 0 0   -5  #   RecrDist_GP_1_area_1_month_10_dev_se
#-0.99   0.99    0   0   0 0   -6  #   RecrDist_GP_1_area_1_month_10_dev_autocorr
#0.0001  2   0.4 0 0 0   -5  #   RecrDist_GP_1_area_1_month_10_dev_se
#-0.99   0.99    0   0   0 0   -6  #   RecrDist_GP_1_area_1_month_10_dev_autocorr
#
#_seasonal_effects_on_biology_parms
 0 0 0 0 0 0 0 0 0 0 #_femwtlen1,femwtlen2,mat1,mat2,fec1,fec2,Malewtlen1,malewtlen2,L1,K
#_ LO HI INIT PRIOR PR_SD PR_type PHASE
#_Cond -2 2 0 0 -1 99 -2 #_placeholder when no seasonal MG parameters
#
3 #_Spawner-Recruitment; Options: 2=Ricker; 3=std_B-H; 4=SCAA; 5=Hockey; 6=B-H_flattop; 7=survival_3Parm; 8=Shepherd_3Parm; 9=RickerPower_3parm
1  # 0/1 to use steepness in initial equ recruitment calculation
0  #  future feature:  0/1 to make realized sigmaR a function of SR curvature
#_          LO            HI          INIT         PRIOR         PR_SD       PR_type      PHASE    env-var    use_dev   dev_mnyr   dev_mxyr     dev_PH      Block    Blk_Fxn #  parm_name
             3            31       13.6623          10.3            10             0          1          0          0          0          0          0          0          0 # SR_LN(R0)
           0.2           0.9           0.9           0.7          0.05             0          -3          0          0          0          0          0          0          0 # SR_BH_steep
             0             2             1           0.8           0.8             0          -2          0          0          0          0          0          0          0 # SR_sigmaR
            -5             5             0             0             1             0         -4          0          0          0          0          0          0          0 # SR_regime
             0             0             0             0             0             0        -99          0          0          0          0          0          0          0 # SR_autocorr
#_no timevary SR parameters
1 #do_recdev:  0=none; 1=devvector (R=F(SSB)+dev); 2=deviations (R=F(SSB)+dev); 3=deviations (R=R0*dev; dev2=R-f(SSB)); 4=like 3 with sum(dev2) adding penalty
1975 #1965 # first year of main recr_devs; early devs can preceed this era
2019 # last year of main recr_devs; forecast devs start in following year
2 #_recdev phase 
1 # (0/1) to read 13 advanced options
 -5 #_recdev_early_start (0=none; neg value makes relative to recdev_start)
 4 #_recdev_early_phase
 -1 #_forecast_recruitment phase (incl. late recr) (0 value resets to maxphase+1)
 1 #_lambda for Fcast_recr_like occurring before endyr+1

1949.6   #_last_early_yr_nobias_adj_in_MPD 
1975.3   #_first_yr_fullbias_adj_in_MPD 
2019.5   #_last_yr_fullbias_adj_in_MPD 
2034.0   #_first_recent_yr_nobias_adj_in_MPD 
0.9537  #_max_bias_adj_in_MPD (1.0 to mimic pre-2009 models) 

#1951.8   #_last_early_yr_nobias_adj_in_MPD 
#1979.5   #_first_yr_fullbias_adj_in_MPD 
#2021.8   #_last_yr_fullbias_adj_in_MPD 
#2023.0   #_first_recent_yr_nobias_adj_in_MPD 
#0.9716  #_max_bias_adj_in_MPD (1.0 to mimic pre-2009 models)

# 1900 #_last_yr_nobias_adj_in_MPD; begin of ramp
# 1977 #_first_yr_fullbias_adj_in_MPD; begin of plateau
# 2010 #_last_yr_fullbias_adj_in_MPD
# 2024 #_end_yr_for_ramp_in_MPD (can be in forecast to shape ramp, but SS sets bias_adj to 0.0 for fcast yrs)
# 1 #_max_bias_adj_in_MPD (-1 to override ramp and set biasadj=1.0 for all estimated recdevs)
 
 0 #_period of cycles in recruitment (N parms read below)
 -5 #min rec_dev
 5 #max rec_dev
 0 #_read_recdevs
#_end of advanced SR options
#
#_placeholder for full parameter lines for recruitment cycles
# read specified recr devs
#_Yr Input_value
#
# all recruitment deviations
#  1970E 1971E 1972E 1973E 1974E 1975R 1976R 1977R 1978R 1979R 1980R 1981R 1982R 1983R 1984R 1985R 1986R 1987R 1988R 1989R 1990R 1991R 1992R 1993R 1994R 1995R 1996R 1997R 1998R 1999R 2000R 2001R 2002R 2003R 2004R 2005R 2006R 2007R 2008R 2009R 2010R 2011R 2012R 2013R 2014F 2015F 2016F 2017F 2018F 2019F 2020F 2021F 2022F 2023F 2024F 2025F 2026F 2027F
#  -2.16505 0.0444961 0.157103 1.21683 1.2152 -3.816 -0.964825 -4.07031 -1.78328 -0.204702 -0.742996 -1.48992 -0.0250199 -0.474948 0.652013 0.687837 1.25327 0.522145 0.694741 -1.10056 -0.255995 -0.176309 1.83247 1.35021 -3.57434 -1.41621 0.508816 2.16029 1.37847 -3.50419 1.71382 1.51221 2.06951 0.229493 1.71115 -0.182272 0.451098 1.52804 -0.86953 -0.0054146 0.307943 1.39474 0.907347 1.7912 1.53734 0.661679 -0.190542 4.80901e-007 0 0 0 0 0 0 0 0 0 0
# implementation error by year in forecast:  0 0 0 0 0 0 0 0 0 0
#
#Fishing Mortality info 
0.2 # F ballpark
-2001 # F ballpark year (neg value to disable)
4 # F_Method:  1=Pope; 2=instan. F; 3=hybrid (hybrid is recommended)
2.95 # max F or harvest rate, depends on F_Method
# F I
 1 0.1 1 # CM_E
 2 0.1 1 # CM_W
-9999 1 1 # end of list# no additional F input needed for Fmethod 1
# if Fmethod=2; read overall start F value; overall phase; N detailed inputs to read
# if Fmethod=3; read N iterations for tuning for Fmethod 3
4  # N iterations for tuning F in hybrid method (recommend 3 to 7)
#
#_initial_F_parms; count = 1
#_ LO HI INIT PRIOR PR_SD  PR_type  PHASE
0 2.5 0.45 0 99 0 1 # InitF_1_
#2027 2068
# F rates by fleet
# Yr:  1964 1965 1966 1967 1968 1969 1970 1971 1972 1973 1974 1975 1976 1977 1978 1979 1980 1981 1982 1983 1984 1985 1986 1987 1988 1989 1990 1991 1992 1993 1994 1995 1996 1997 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024 2025 2026 2027
# seas:  1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
# Domed_FISHERY 0.337973 0.387779 0.184833 0.238457 0.0815246 0.0431406 0.0240968 0.0616983 0.0346782 0.125811 0.170981 0.122045 0.274285 0.255738 0.631636 0.782896 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
# Logistic_FISHERY 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0.183518 0.0834884 0.217172 0.473152 0.591764 0.624362 0.385241 0.658164 0.452224 0.688566 0.796993 0.978955 0.793789 0.451699 0.646579 0.778654 0.574948 0.399491 0.458687 0.319463 0.586723 0.535981 0.452636 0.481724 0.551858 0.408753 0.200199 0.438491 0.432448 0.428045 0.434612 0.499148 0.408538 0.192185 0.323962 0.319148 0.329658 0.282012 0.175915 0.175915 0.175915 0.175915 0.175916 0.175924 0.175956 0.176033 0.176153 0.176292
#
#_Q_setup for fleets with cpue or survey data
#_1:  fleet number
#_2:  link type: (1=simple q, 1 parm; 2=mirror simple q, 1 mirrored parm; 3=q and power, 2 parm; 4=mirror with offset, 2 parm)
#_3:  extra input for link, i.e. mirror fleet# or dev index number
#_4:  0/1 to select extra sd parameter
#_5:  0/1 for biasadj or not
#_6:  0/1 to float
#_   fleet      link link_info  extra_se   biasadj     float  #  fleetname
#         3         1         0         0         0         0  #  Dredge
         3         1         0         0         0         0  #  Dredge
         4         1         0         0         0         0  #  SMAST.LrgCam
         5         1         0         0         0         0  #  SMAST.SmallCam
         6         1         0         0         0         0  #  Winter.BTS
         7         1         0         0         0         0  #  Alb.Fall.BTS.20+mm
         8         1         0         0         0         0  #  Bigelow.Fall.BTS.20+mm
         9         1         0         0         0         0  #  Alb.Spr.BTS.20+mm
        10         1         0         0         0         0  #  Bigelow.Spr.BTS.20+mm
        11         1         0         0         0         0  #  Unlined.Dredge
        12         1         0         0         0         0  #  HabCam
        13         1         0         0         0         0  #  DDrop
#        14         1         0         0         0         1  #  VIMS        
-9999 0 0 0 0 0
#
#_Q_parms(if_any);Qunits_are_ln(q)
#_          LO            HI          INIT         PRIOR         PR_SD       PR_type      PHASE    env-var    use_dev   dev_mnyr   dev_mxyr     dev_PH      Block    Blk_Fxn  #  parm_name
#          -1.6         -0.22     -0.515357         -0.69            10             1          1          0          0          0          0          0          0          0  #  LnQ_base_Dredge(3)
          -1.6         -0.22     -0.515357         -0.69             5             1         1          0          0          0          0          0          0          0  #  LnQ_base_Dredge(3)
            -3             1     -0.396304         -0.69           0.1             0         1          0          0          0          0          0          0          0  #  LnQ_base_SMAST.LrgCam(4)
            -3             1     -0.518998         -0.69           0.1             0         -1          0          0          0          0          0          0          0  #  LnQ_base_SMAST.SmallCam(5)
           -35             1      -10.6857           -14           0.1             0         1          0          0          0          0          0          0          0  #  LnQ_base_Winter.BTS(6)
           -35             1      -9.69163           -14           0.1             0         -1          0          0          0          0          0          0          0  #  LnQ_base_Alb.Fall.BTS.20+mm(7)
           -35             1      -8.28529           -14           0.1             0         -1          0          0          0          0          0          0          0  #  LnQ_base_Bigelow.Fall.BTS.20+mm(8)
           -35             1      -10.1872           -14           0.1             0         -1          0          0          0          0          0          0          0  #  LnQ_base_Alb.Spr.BTS.20+mm(9)
           -35             1      -9.86213           -14           0.1             0         -1          0          0          0          0          0          0          0  #  LnQ_base_Bigelow.Spr.BTS.20+mm(10)
           -35             1      -9.40059           -14           0.1             0         1          0          0          0          0          0          0          0  #  LnQ_base_Unlined.Dredge(11)
            -3             1     -0.360568         -0.69           0.1             0         1          0          0          0          0          0          0          0  #  LnQ_base_HabCam(12)
            -3             1      0.0144366         -0.69           0.1             0         1          0          0          0          0          0          0          0  #  LnQ_base_DDrop(13)
#            -3             0     0.0144366         -0.69           0.1             0         -1          0          0          0          0          0          0          0  #  LnQ_base_VIMS(14) 
#_no timevary Q parameters
#
#_size_selex_patterns
#Pattern:_0; parm=0; selex=1.0 for all sizes
#Pattern:_1; parm=2; logistic; with 95% width specification
#Pattern:_5; parm=2; mirror another size selex; PARMS pick the min-max bin to mirror
#Pattern:_15; parm=0; mirror another age or length selex
#Pattern:_6; parm=2+special; non-parm len selex
#Pattern:_43; parm=2+special+2;  like 6, with 2 additional param for scaling (average over bin range)
#Pattern:_8; parm=8; New doublelogistic with smooth transitions and constant above Linf option
#Pattern:_9; parm=6; simple 4-parm double logistic with starting length; parm 5 is first length; parm 6=1 does desc as offset
#Pattern:_21; parm=2+special; non-parm len selex, read as pairs of size, then selex
#Pattern:_22; parm=4; double_normal as in CASAL
#Pattern:_23; parm=6; double_normal where final value is directly equal to sp(6) so can be >1.0
#Pattern:_24; parm=6; double_normal with sel(minL) and sel(maxL), using joiners
#Pattern:_25; parm=3; exponential-logistic in size
#Pattern:_27; parm=3+special; cubic spline 
#Pattern:_42; parm=2+special+3; // like 27, with 2 additional param for scaling (average over bin range)
#_discard_options:_0=none;_1=define_retention;_2=retention&mortality;_3=all_discarded_dead;_4=define_dome-shaped_retention
#_Pattern Discard Male Special
 24 0 0 0 # 1 Domed_FISHERY
 1 0 0 0 # 2 Logistic_FISHERY
 1 0 0 0 # 3 Dredge
 1 0 0 0 # 4 SMAST.LrgCam
 1 0 0 0 # 5 SMAST.SmallCam
 1 0 0 0 # 6 Winter.BTS
 24 0 0 0 # 7 Alb.Fall.BTS.20+mm
 24 0 0 0 # 8 Bigelow.Fall.BTS.20+mm
 24 0 0 0 # 9 Alb.Spr.BTS.20+mm
 24 0 0 0 # 10 Bigelow.Spr.BTS.20+mm
 1 0 0 0 # 11 Unlined.Dredge
 1 0 0 0 # 12 HabCam
 1 0 0 0 # 13 DDrop
 1 0 0 0 # 14 VIMS.MAB
 15 0 0 3 # 15 VIMS.GB
#
#_age_selex_patterns
#Pattern:_0; parm=0; selex=1.0 for ages 0 to maxage
#Pattern:_10; parm=0; selex=1.0 for ages 1 to maxage
#Pattern:_11; parm=2; selex=1.0  for specified min-max age
#Pattern:_12; parm=2; age logistic
#Pattern:_13; parm=8; age double logistic
#Pattern:_14; parm=nages+1; age empirical
#Pattern:_15; parm=0; mirror another age or length selex
#Pattern:_16; parm=2; Coleraine - Gaussian
#Pattern:_17; parm=nages+1; empirical as random walk  N parameters to read can be overridden by setting special to non-zero
#Pattern:_41; parm=2+nages+1; // like 17, with 2 additional param for scaling (average over bin range)
#Pattern:_18; parm=8; double logistic - smooth transition
#Pattern:_19; parm=6; simple 4-parm double logistic with starting age
#Pattern:_20; parm=6; double_normal,using joiners
#Pattern:_26; parm=3; exponential-logistic in age
#Pattern:_27; parm=3+special; cubic spline in age
#Pattern:_42; parm=2+special+3; // cubic spline; with 2 additional param for scaling (average over bin range)
#_Pattern Discard Male Special
 0 0 0 0 # 1 Domed_FISHERY
 0 0 0 0 # 2 Logistic_FISHERY
 0 0 0 0 # 3 Dredge
 0 0 0 0 # 4 SMAST.LrgCam
 0 0 0 0 # 5 SMAST.SmallCam
 0 0 0 0 # 6 Winter.BTS
 0 0 0 0 # 7 Alb.Fall.BTS.20+mm
 0 0 0 0 # 8 Bigelow.Fall.BTS.20+mm
 0 0 0 0 # 9 Alb.Spr.BTS.20+mm
 0 0 0 0 # 10 Bigelow.Spr.BTS.20+mm
 0 0 0 0 # 11 Unlined.Dredge
 0 0 0 0 # 12 HabCam
 0 0 0 0 # 13 DDrop
 0 0 0 0 # 14 VIMS 
 0 0 0 0 # 14 VIMS 
#
#_          LO            HI          INIT         PRIOR         PR_SD       PR_type      PHASE    env-var    use_dev   dev_mnyr   dev_mxyr     dev_PH      Block    Blk_Fxn  #  parm_name
# 1   Domed_FISHERY LenSelex
             5          15.1       7.21724             7             1             0          2          0          0          0          0          0          0          0  #  Size_DblN_peak_Domed_FISHERY(1)
           -12             3       -10.163            -5             1             0          3          0          0          0          0          0          0          0  #  Size_DblN_top_logit_Domed_FISHERY(1)
            -4            12    -0.0438074           0.5             1             0          3          0          0          0          0          0          0          0  #  Size_DblN_ascend_se_Domed_FISHERY(1)
            -2             6        2.3202           0.5             1             0          3          0          0          0          0          0          0          0  #  Size_DblN_descend_se_Domed_FISHERY(1)
           -15             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_start_logit_Domed_FISHERY(1)
            -5             5      -4.28917             0             1             0          3          0          0          0          0          0          0          0  #  Size_DblN_end_logit_Domed_FISHERY(1)
# 2   Logistic_FISHERY LenSelex
             4            12       10.5478             5             1             0          2          0          0          0          0          0          1          0  #  Size_inflection_Logistic_FISHERY(2)
           0.01            12       1.57669             2             1             0          3          0          0          0          0          0          1          0  #  Size_95%width_Logistic_FISHERY(2)
# 3   Dredge LenSelex
             2             12             3             4             1             0         2          0          0          0          0          0          0          0  #  Size_inflection_Dredge(3)
           0.01             5           0.1             1             1             0         3          0          0          0          0          0          0          0  #  Size_95%width_Dredge(3)
# 4   SMAST.LrgCam LenSelex
             2             12         4.195             4             1             0          2          0          0          0          0          0          0          0  #  Size_inflection_SMAST.LrgCam(4)
           0.01             5      0.134967             1             1             0          3          0          0          0          0          0          0          0  #  Size_95%width_SMAST.LrgCam(4)
# 5   SMAST.SmallCam LenSelex
             2             12             3             4             1             0         -2          0          0          0          0          0          0          0  #  Size_inflection_SMAST.SmallCam(5)
           0.01             5           0.1             1             1             0         -3          0          0          0          0          0          0          0  #  Size_95%width_SMAST.SmallCam(5)
# 6   Winter.BTS LenSelex
             2            12       4.14394             4             1             0          2          0          0          0          0          0          0          0  #  Size_inflection_Winter.BTS(6)
           0.01             5      0.181247             1             1             0          3          0          0          0          0          0          0          0  #  Size_95%width_Winter.BTS(6)
# 7   Alb.Fall.BTS.20+mm LenSelex
             5          15.1             7             7             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_peak_Alb.Fall.BTS.20+mm(7)
           -12             3            -5            -5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_top_logit_Alb.Fall.BTS.20+mm(7)
            -4            12           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_ascend_se_Alb.Fall.BTS.20+mm(7)
            -2             6           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_descend_se_Alb.Fall.BTS.20+mm(7)
           -15             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_start_logit_Alb.Fall.BTS.20+mm(7)
            -5             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_end_logit_Alb.Fall.BTS.20+mm(7)
# 8   Bigelow.Fall.BTS.20+mm LenSelex
             5          15.1             7             7             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_peak_Bigelow.Fall.BTS.20+mm(8)
           -12             3            -5            -5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_top_logit_Bigelow.Fall.BTS.20+mm(8)
            -4            12           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_ascend_se_Bigelow.Fall.BTS.20+mm(8)
            -2             6           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_descend_se_Bigelow.Fall.BTS.20+mm(8)
           -15             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_start_logit_Bigelow.Fall.BTS.20+mm(8)
            -5             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_end_logit_Bigelow.Fall.BTS.20+mm(8)
# 9   Alb.Spr.BTS.20+mm LenSelex
             5          15.1             7             7             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_peak_Alb.Spr.BTS.20+mm(9)
           -12             3            -5            -5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_top_logit_Alb.Spr.BTS.20+mm(9)
            -4            12           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_ascend_se_Alb.Spr.BTS.20+mm(9)
            -2             6           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_descend_se_Alb.Spr.BTS.20+mm(9)
           -15             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_start_logit_Alb.Spr.BTS.20+mm(9)
            -5             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_end_logit_Alb.Spr.BTS.20+mm(9)
# 10   Bigelow.Spr.BTS.20+mm LenSelex
             5          15.1             7             7             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_peak_Bigelow.Spr.BTS.20+mm(10)
           -12             3            -5            -5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_top_logit_Bigelow.Spr.BTS.20+mm(10)
            -4            12           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_ascend_se_Bigelow.Spr.BTS.20+mm(10)
            -2             6           0.5           0.5             1             0         -3          0          0          0          0          0          0          0  #  Size_DblN_descend_se_Bigelow.Spr.BTS.20+mm(10)
           -15             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_start_logit_Bigelow.Spr.BTS.20+mm(10)
            -5             5          -999          -999             1             0         -2          0          0          0          0          0          0          0  #  Size_DblN_end_logit_Bigelow.Spr.BTS.20+mm(10)
# 11   Unlined.Dredge LenSelex
             2            12        4.3531             4             1             0          3          0          0          0          0          0          0          0  #  Size_inflection_Unlined.Dredge(11)
           0.01             5      0.164091             1             1             0          3          0          0          0          0          0          0          0  #  Size_95%width_Unlined.Dredge(11)
# 12   HabCam LenSelex
             2             12            3             4             1             0         2          0          0          0          0          0          0          0  #  Size_inflection_HabCam(12)
           0.01             5           0.1             1             1             0         3          0          0          0          0          0          0          0  #  Size_95%width_HabCam(12)
# 13   DDrop LenSelex
             2             12            3             4             1             0         2          0          0          0          0          0          0          0  #  Size_inflection_DDrop(13)
           0.01             5           0.1             1             1             0         3          0          0          0          0          0          0          0  #  Size_95%width_DDrop(13)
## 14   VIMS LenSelex
             2             12             3             4             1             0         2          0          0          0          0          0          0          0  #  Size_inflection_VIMS(14)
           0.01             5           0.1             1             1             0         2          0          0          0          0          0          0          0  #  Size_95%width_VIMS(14)

# 1   Domed_FISHERY AgeSelex
# 2   Logistic_FISHERY AgeSelex
# 3   Dredge AgeSelex
# 4   SMAST.LrgCam AgeSelex
# 5   SMAST.SmallCam AgeSelex
# 6   Winter.BTS AgeSelex
# 7   Alb.Fall.BTS.20+mm AgeSelex
# 8   Bigelow.Fall.BTS.20+mm AgeSelex
# 9   Alb.Spr.BTS.20+mm AgeSelex
# 10   Bigelow.Spr.BTS.20+mm AgeSelex
# 11   Unlined.Dredge AgeSelex
# 12   HabCam AgeSelex
# 13   DDrop AgeSelex
# 14   VIMS AgeSelex
# timevary selex parameters 
#_          LO            HI          INIT         PRIOR         PR_SD       PR_type    PHASE  #  parm_name
     -0.693147      0.405465     -0.249841             0      0.274653             6      4  # Size_inflection_Logistic_FISHERY(2)_BLK1mult_1975
     -0.693147      0.405465    -0.0866028             0      0.274653             6      4  # Size_inflection_Logistic_FISHERY(2)_BLK1mult_1998
     -0.693147      0.405465     -0.055558             0      0.274653             6      4  # Size_inflection_Logistic_FISHERY(2)_BLK1mult_2002
      -2.99573       1.79176     -0.255572             0       1.19687             6      4  # Size_95%width_Logistic_FISHERY(2)_BLK1mult_1975
      -2.99573       1.79176    0.00740003             0       1.19687             6      4  # Size_95%width_Logistic_FISHERY(2)_BLK1mult_1998
      -2.99573       1.79176     -0.436687             0       1.19687             6      4  # Size_95%width_Logistic_FISHERY(2)_BLK1mult_2002
# info on dev vectors created for selex parms are reported with other devs after tag parameter section 
#
0   #  use 2D_AR1 selectivity(0/1):  experimental feature
#_no 2D_AR1 selex offset used
#
# Tag loss and Tag reporting parameters go next
0  # TG_custom:  0=no read and autogen if tag data exist; 1=read
#_Cond -6 6 1 1 2 0.01 -4 0 0 0 0 0 0 0  #_placeholder if no parameters
#
# deviation vectors for timevary parameters
#  base   base first block   block  env  env   dev   dev   dev   dev   dev
#  type  index  parm trend pattern link  var  vectr link _mnyr  mxyr phase  dev_vector
#      1     1     1     0     0     0     0     1     1  1975  2016     4 0.488469 -0.283038 -0.390103 -0.469145 -0.640106 0.0304386 0.725834 0.209626 -0.862055 -1.7047 -1.73678 -1.00463 -0.748976 -1.24604 -1.05937 -0.0589685 0.571293 -0.310482 0.321008 -0.00321038 0.93701 0.343498 -1.38404 -1.75418 -1.67525 -1.58345 -1.92693 -2.5575 -1.49876 0.862256 -1.46968 -1.97146 -1.72625 -1.8777 -2.26984 -2.01876 -2.34363 -1.99983 -1.38112 -2.08057 -0.841242 0.240431
#      1     5     3     0     0     0     0     2     1  1975  2016     5 -2.34173 -1.89312 -2.41198 -2.97529 -2.85409 -1.20404 -1.66225 -1.68459 0.277495 -1.67094 -0.406621 -0.896963 -0.605717 -1.92719 -2.5659 -2.32028 -1.00742 -0.860121 -0.31114 -2.83398 -1.68961 -0.965525 -1.53235 0.0411374 -2.41516 -3.23907 0.342927 -1.74657 -0.476268 -1.61174 -0.586834 -1.58941 -2.23967 0.34008 -1.22329 -0.282686 -2.47239 0.454601 -1.8496 -2.02342 -0.287921 -2.29028
#      5     7     5     1     0     0     0     0     0     0     0     0
#      5     8     8     1     0     0     0     0     0     0     0     0
     #
# Input variance adjustments factors: 
 #_1=add_to_survey_CV
 #_2=add_to_discard_stddev
 #_3=add_to_bodywt_CV
 #_4=mult_by_lencomp_N
 #_5=mult_by_agecomp_N
 #_6=mult_by_size-at-age_N
 #_7=mult_by_generalized_sizecomp
#_Factor  Fleet  Value
4 1 2
4 2 2
4 3 0.5
4 4 1
4 6 1.75
4 11 3
4 12 0.75
4 13 2.5
4 14 0.25
5 14 0.5
 -9999   1    0  # terminator
#
4 #_maxlambdaphase
1 #_sd_offset; must be 1 if any growthCV, sigmaR, or survey extraSD is an estimated parameter
# read 26 changes to default Lambdas (default value is 1.0)
# Like_comp codes:  1=surv; 2=disc; 3=mnwt; 4=length; 5=age; 6=SizeFreq; 7=sizeage; 8=catch; 9=init_equ_catch; 
# 10=recrdev; 11=parm_prior; 12=parm_dev; 13=CrashPen; 14=Morphcomp; 15=Tag-comp; 16=Tag-negbin; 17=F_ballpark; 18=initEQregime
#like_comp fleet  phase  value  sizefreq_method
# 8 1 1 0 1
# 8 2 1 0 1
 1 3 1 1 1
 1 4 1 1 1
 1 5 1 0 1
 1 6 1 1 1
 1 7 1 0 1
 1 8 1 0 1
 1 9 1 0 1
 1 10 1 0 1
 1 11 1 1 1
 1 12 1 1 1
 1 13 1 1 1
 4 1 1 1 1
 4 2 1 1 1
 4 3 1 1 1
 4 4 1 1 1
 4 5 1 0 1
 4 6 1 1 1
 4 7 1 0 1
 4 8 1 0 1
 4 9 1 0 1
 4 10 1 0 1
 4 11 1 1 1
 4 12 1 1 1
 4 13 1 1 1
 4 14 1 1 1
 4 15 1 0 1
 5 14 1 1 1
 5 15 1 0 1
-9999  1  1  1  1  #  terminator
#
# lambdas (for info only; columns are phases)
#  0 0 0 0 #_CPUE/survey:_1
#  0 0 0 0 #_CPUE/survey:_2
#  1 1 1 1 #_CPUE/survey:_3
#  1 1 1 1 #_CPUE/survey:_4
#  0 0 0 0 #_CPUE/survey:_5
#  1 1 1 1 #_CPUE/survey:_6
#  0 0 0 0 #_CPUE/survey:_7
#  0 0 0 0 #_CPUE/survey:_8
#  0 0 0 0 #_CPUE/survey:_9
#  0 0 0 0 #_CPUE/survey:_10
#  1 1 1 1 #_CPUE/survey:_11
#  1 1 1 1 #_CPUE/survey:_12
#  1 1 1 1 #_CPUE/survey:_13
#  1 1 1 1 #_lencomp:_1
#  1 1 1 1 #_lencomp:_2
#  1 1 1 1 #_lencomp:_3
#  1 1 1 1 #_lencomp:_4
#  0 0 0 0 #_lencomp:_5
#  1 1 1 1 #_lencomp:_6
#  0 0 0 0 #_lencomp:_7
#  0 0 0 0 #_lencomp:_8
#  0 0 0 0 #_lencomp:_9
#  0 0 0 0 #_lencomp:_10
#  1 1 1 1 #_lencomp:_11
#  1 1 1 1 #_lencomp:_12
#  1 1 1 1 #_lencomp:_13
#  1 1 1 1 #_init_equ_catch
#  1 1 1 1 #_recruitments
#  1 1 1 1 #_parameter-priors
#  1 1 1 1 #_parameter-dev-vectors
#  1 1 1 1 #_crashPenLambda
#  0 0 0 0 # F_ballpark_lambda
0 # (0/1) read specs for more stddev reporting 
 # 0 0 0 0 0 0 0 0 0 # placeholder for # selex_fleet, 1=len/2=age/3=both, year, N selex bins, 0 or Growth pattern, N growth ages, 0 or NatAge_area(-1 for all), NatAge_yr, N Natages
 # placeholder for vector of selex bins to be reported
 # placeholder for vector of growth ages to be reported
 # placeholder for vector of NatAges ages to be reported
999

