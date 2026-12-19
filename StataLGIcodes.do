. br
. label values SDemQ3 arealabel
. encode Gender, gen (gender_01)
. order gender_01, after (Gender)
. drop Gender
. rename gender_01 Gender
. label define gender_01 1 "female" 2 "male", replace
. label variable DietQ1 "Fast food per week"
. label variable DietQ2 "Fruit per day"
. label variable DietB1 "Fasting pattern"
. label variable DietB2 "Fast food consumption"
. label variable DietB13 "use of medication"
. codebook
. label variable ExcB1 "Gym or home exercise"
. label variable ExcB2 "exercise break in between study"
. label variable SleepB1 "siesta"
. label variable ReMiB4 "General well-being activity"
. gen hscrpmgl_cat=.
. drop hscrpmgl_cat
. gen HSCRPmgL_cat=.
. replace HSCRPmgL_cat = 1 if HSCRPmgL < 1
. replace HSCRPmgL_cat = 2 if HSCRPmgL >= 1 & HSCRPmgL <= 3
. replace HSCRPmgL_cat = 3 if HSCRPmgL > 3
. label define crp_lbl 1 "Low" 2 "Moderate" 3 "High"
. label define HSCRPmgL_lbl 1 "Normal(0-0.9)" 2 "LGI(1-3)" 3 "Higher LGI(3+)"
. label values HSCRPmgL_cat HSCRPmgL_lbl
. order HSCRPmgL_cat, after (HSCRPmgL)
. encode Address, gen (address_01)
. order address_01, after (Address)
. gen BMI_cat=.
. replace BMI_cat=1 if BMI<18.5
. replace BMI_cat=2 if BMI>=18.5 & BMI<=22.9
. replace BMI_cat=3 if BMI>=23 & BMI<=24.9
. replace BMI_cat=4 if BMI>=25 & BMI<=29.9
. replace BMI_cat=5 if BMI>=30
. label define BMI_lbl 1 "Underweight(<18.5)" 2 "Normal weight(18.5-22.9)" 3 "Overweight at risk(23-24.9)" 4 "Obese I(25-29
> .9)" 5 "Obese II(>=30)"
. label values BMI_cat BMI_lbl
. order BMI_cat, after (BMI)
. describe Gender
. tab Gender
. drop Address
. rename address_01 Address
. encode SDemQ2, gen (SDemQ2_cat)
. order SDemQ2_cat, after (SDemQ2)
. drop SDemQ2
. rename SDemQ2_cat SDemQ2
. label define SDemQ10_lbl 1 "Less than 50,000" 2 "50,000-100,000" 3 "100,000-150,000" 4 "150,000-200,000" 5 "More than 200
> ,000"
. label values SDemQ10 SDemQ10_lbl
. encode SDemQ11, gen (SDemQ11_cat)
. order SDemQ11_cat, after (SDemQ11)
. drop SDemQ11
. rename SDemQ11_cat SDemQ11
. label define DietQ1_lbl 1 "0–1" 2 "2–3" 3 "4 or more"
. label values DietQ1 DietQ1_lbl
. label define DietQ2_lbl 1  "2 or more"  2 "1"  3 "0"
. label values DietQ2 DietQ2_lbl
. label define DietB1_lbl 1 "During Ramadan only" 2 "On weekly/monthly basis" 3 "Usually don't fast"
. label values DietB1 DietB1_lbl
. label define DietB2_lbl 1 "Almost Daily" 2 "Multiple times a week" 3 "Once a week"  4 "Once a month"  5 "Not at all" 6 "O
> thers" 
. label values DietB2 DietB2_lbl
. label define DietB13_lbl 1 "Yes" 2 "No"
. label values DietB13 DietB13_lbl
. label define ExcB1_lbl 1 "Go to gym" 2 "Use home exercise equipment" 3 "None of the above"
. label values ExcB1 ExcB1_lbl
. label define ExcB2_lbl 1 "Every 30 minutes or less"  2 "Every hour" 3 "Haven't paid attention"
. label values ExcB2 ExcB2_lbl
. label define SleepB1_lbl 1 "Yes" 2 "No" 3 "Only when feeling tired"
. label values SleepB1 SleepB1_lbl
. label define ReMiB4_lbl2 1 "Wellbeing activity" 2 "Wellbeing activity" 3 "Wellbeing activity" 4 "Wellbeing activity" 5 "W
> ellbeing activity" 6 "None" 7 "Other activities", replace
. label values ReMiB4 ReMiB4_lbl2
. recode ReMiB4 (1 2 3 4 5 =1) (6=2) (7=3), gen(ReMiB4_mod)
. recode ReMiB4_mod (17=1), gen (ReMiBr_mod2)
. label variable ReMiBr_mod2 "General well-being activity"
. label define ReMiBr_mod2_label 1 "Wellbeing activity" 2 "None"
. label values ReMiBr_mod2 ReMiBr_mod2_label
. label define ReMiBr_mod2_label 1 "Yes" 2 "None", replace
. summarize Age BMI_cat
. summarize BMI_cat
. tabulate BMI_cat
. tabstat BMI_cat
. tabstat HSCRPmgL, stat (median iqr)
. summarize Gender
. tabulate Gender
. summarize HSCRPmgL
. summarize HSCRPmgL, detail
. sum Age
. sum Gender
. tab Gender
. sum SDemQ10
. tab SDemQ10
. sum BMI_cat
. tab BMI_cat
. sum BMI
. sum HSCRPmgL
. tab HSCRPmgL_cat
. tab Address
. sum DietQ1
. tab DietQ1
. tab DietB13
. tab SleepB1
. tab HSCRPmgL_cat SleepB1, chi2 row col expected
. tab HSCRPmgL_cat DietQ1, chi2 row col expected. 
. gen HSCRP_cat=.
. replace HSCRP_cat=1 if HSCRPmgL<1
. replace HSCRP_cat=2 if HSCRPmgL>1
. replace HSCRP_cat=2 if HSCRPmgL>=1
. label define HSCRP_lbl 1 "Normal(0-0.9)" 2 "LGI(1+)"
. label values HSCRP_cat HSCRP_lbl
. order HSCRP_cat, after (HSCRPmgL)
. tab HSCRP_cat BMI_cat , chi2 row col nof
. tab HSCRP_cat BMI_cat , chi2 row col
. tab HSCRP_cat SDemQ10 , exact
. tab HSCRP_cat Age , exact
. tab HSCRP_cat Gender, exact
. tab HSCRP_cat Gender, chi2 row col
. tab HSCRP_cat Age, chi2 row col
. tab HSCRP_cat DietQ1, exact
. tab HSCRP_cat DietQ2, exact
. tab HSCRP_cat DietQ2, chi2 row
. tab HSCRP_cat DietQ2, chi2 col
. tab HSCRP_cat DietB1, exact
. tab HSCRP_cat DietB2, exact
. tab HSCRP_cat DietB13, exact
. tab HSCRP_cat ExcB1, exact
. tab HSCRP_cat ExcB2, exact
. tab HSCRP_cat SleepB1, exact
. tab HSCRP_cat ReMiBr_mod2, exact
. tab HSCRP_cat ReMiBr_mod2, chi2 col
. replace HSCRP_cat = HSCRP_cat - 1
. label define HSCRP_lbl 0 "Normal(0-0.9)" 1 "LGI(1+)", replace
. logistic HSCRP_cat Age DietQ2 ReMiBr_mod2
. logistic HSCRP_cat Age i.DietQ2 i.ReMiBr_mod2
. label define DietQ2_lbl 3 "2 or more servings/day" 2 "1 serving/day" 1 "0 serving/day", replace
. label define ReMiBr_mod2_label 1 "Active wellbeing activity" 0 "No wellbeing activity", replace
. logistic HSCRP_cat Age i.DietQ2 i.ReMiBr_mod2
. replace ReMiBr_mod2 = ReMiBr_mod2 - 1
. recode ReMiBr_mod2 (2 = 0)
. logistic HSCRP_cat Age DietQ2 ReMiBr_mod2
. logistic HSCRP_cat Age i.DietQ2 i.ReMiBr_mod2
. label define DietQ2_lbl 1 "2 or more serving/day" 2 "1 serving/day" 3 "0 servings/day", replace
. recode DietQ2 (3 = 1)
. recode DietQ2 (1 = 3)
. logistic HSCRP_cat Age i.DietQ2 i.ReMiBr_mod2
. recode DietQ2 (3=1) (1=3)
. label define DietQ2_lbl 3 "2 or more serving/day" 2 "1 serving/day" 1 "0 servings/day", replace
. recode DietQ2 (1=3) (3=1)
. label define DietQ2_lbl 1 "0 servings/day" 2 "1 serving/day" 3 "2 or more serving/day", replace
. logistic HSCRP_cat Age i.DietQ2 i.ReMiBr_mod2
. tab Age HSCRP_cat, row chi2
. tab Age HSCRP_cat, exact
. tab Age HSCRP_cat, exact row
. tab ReMiBr_mod2 HSCRP_cat, row chi2
. logistic HSCRP_cat Age i.DietQ2 i.ReMiBr_mod2
. logistic HSCRP_cat Age i.Gender
. logistic HSCRP_cat Age i.Gender i.DietQ2
. logistic HSCRP_cat DietQ2
. logistic HSCRP_cat i.DietQ2
. logistic HSCRP_cat i.ReMiBr_mod2
. logistic HSCRP_cat Age i.Gender i.ReMiBr_mod2
. logistic HSCRP_cat Age i.Gender i.DietQ2
. logistic HSCRP_cat Age i.Gender i.BMI_cat i.DietQ2
. logistic HSCRP_cat Age
. logistic HSCRP_cat DietQ2
. logistic HSCRP_cat i.Age
. logistic HSCRP_cat i.DietQ2
. logistic HSCRP_cat ReMiBr_mod2
. logistic HSCRP_cat i.ReMiBr_mod2
. logistic HSCRP_cat Age i.Gender BMI
. logistic HSCRP_cat Age i.Gender i.BMI_cat
. logistic HSCRP_cat Age i.Gender i.BMI_cat i.DietQ2
. logistic HSCRP_cat Age i.Gender i.BMI_cat i.ReMiBr_mod2
. histogram HSCRPmgL, normal
. summarize HSCRPmgL, detail
. sum HSCRPmgL
. tab HSCRPmgL
. tab HSCRPmgL Gender
. sum HSCRPmgL Gender
. sum Gender HSCRPmgL
. tabstat HSCRPmgL
. tabstat HSCRPmgL, by(Gender)
. regress HSCRPmgL i.BMI_cat
. recode Address (2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39
>  40 41 42 43 44 45 46 47 48 49 50 51 52 53 = 2)
. label define address_01 1 "Outside Hall" 2 "Outside Hall" 3 "Outside Hall" 4 "Outside Hall" 5 "Outside Hall" 6 "Outside H
> all" 7 "Outside Halll" 8 "Outside Hall" 9 "Outside Hall" 10 "Outside Hall" 11 "Outside Hall" 12 "Outside Hall" 13 "Outsid
> e Hall" 14 "Outside Hall" 15 "Outside Hall" 16 "Outside Hall" 17 "Outside Hall" 18 "Outside Hall" 19 "Outside Hall" 20 "H
> all" 21 "Outside Hall" 22 "Outside Hall" 23 "Outside Hall" 24 "Outside Hall" 25 "Outside Hall" 26 "Outside Hall" 27 "Outs
> ide Hall" 28 "Outside Hall" 29 "Outside Hall" 30 "Outside Hall" 31 "Outside Hall" 32 "Outside Hall" 33 "Outside Hall" 34 
> "Outside Hall" 35 "Outside Hall" 36 "Outside Hall" 37 "Outside Hall" 38 "Outside Hall" 39 "Outside Hall" 40 "Outside Hall
> " 41 "Outside Hall" 42 "Outside Hall" 43 "Outside Hall" 44 "Outside Hall" 45 "Outside Hall" 46 "Outside Hall" 47 "Outside
>  Hall" 48 "Outside Hall" 49 "Outside Hall" 50 "Outside Hall" 51 "Outside Hall" 52 "Outside Hall" 53 "Outside Hall", repla
> ce
. recode Address (1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 
> 40 41 42 43 44 45 46 47 48 49 50 51 52 53=1)
. regress HSCRPmgL i.DietQ2
. hist HSCRPmgL
. graph box HSCRPmgL
. graph pie, over(HSCRPmgL)
. histogram HSCRPmgL
. histogram HSCRPmgL, normal
. summarize HSCRPmgL, detail
. graph bar, over(Gender)
. graph bar, over(HSCRPmgL)
. graph bar, over(HSCRPmgL, label(labsize(small)))
. graph bar, over(HSCRPmgL, label(labsize(vsmall)))
. graph box HSCRPmgL
. graph box HSCRPmgL, over (Gender)
. graph box HSCRPmgL, ylabel(0(1)6) over (Gender)
. graph bar (mean) HSCRPmgL, over (Gender) over (BMI_cat)
. graph bar (mean) HSCRPmgL, over (Gender) over (BMI_cat) ylabel(, labsize(small))
. graph bar (mean) HSCRPmgL, over (Gender) over (BMI_cat) ylabel(, labsize(vsmall))
. graph bar (mean) HSCRPmgL, over (Gender) over (BMI_cat)
. graph bar (mean) HSCRPmgL, over (Address)
. graph bar (mean) HSCRPmgL, over (SDemQ10)
. graph bar (mean) HSCRPmgL, over (DietB1)
. tabstat DietB1
. tab DietB1
. label define DietB1_01_lbl 1 "Do not fast weekly/monthly" 2 "Fast weekly/monthly" 3 "Do not fast weekly/monthly"
. label values DietB1_01 DietB1_01_lbl
. recode DietB1_01 (1 3 = 1)
. tab DietB1_01 HSCRPmgL_cat, row chi2
. tab DietB1_01 HSCRP_cat, row chi2
. tab DietB1_01 HSCRPmgL_cat, exact
. tab DietB1_01 HSCRP_cat, exact
. histogram HSCRPmgL, percent normal
. histogram HSCRPmgL, percent normal gap(10)
. graph bar (mean) HSCRPmgL, over(Age)
. logistic HSCRP_cat DietB1_01
. logistic HSCRP_cat i.DietB1_01
. logistic HSCRP_cat Age i.Gender BMI i.DietB1_01
. logistic HSCRP_cat Age i.Gender i.BMI_cat i.DietB1_01
. logistic HSCRP_cat Age i.Gender i.DietB1_01
. logistic HSCRP_cat i.Gender i.BMI_cat i.DietB1_01
. logistic HSCRP_cat Age i.DietB1_01
. tab DietB1_01
. tab ReMiBr_mod2
. tab DietQ2
. tab SleepB1
. graph bar SleepB1
. graph bar (mean)HSCRPmgL, over( SleepB1)
. tab SleepB1 HSCRP_cat, row chi2
. tab ExcB1 HSCRP_cat, row chi2
. tab ExcB1 HSCRP_cat, exact
. tab ExcB2 HSCRP_cat, row chi2
. label define ExcB2_lbl 1 "30 min/60 min" 2 "30 min/60 min" 3 "Haven't paid attention", replace
. recode ExcB2_01 (3=1) (1 2 =2)
. tab ExcB2
. tab ExcB2_01
. tab ExcB2 HSCRP_cat, row chi2
. label define ExcB2_01_lbl 1 "Did not pay attention" 2 "30 min/60 min"
. label values ExcB2_01 ExcB2_01_lbl
. tab ExcB2_01
. tab ExcB2_01 HSCRP_cat, row chi2
. label define ExcB1_lbl 1 "Gym/Home exercise" 2 "Gym/home exercise" 3 "None ", replace
. recode ExcB1_01 (3=1) (1 2 = 2)
. label define ExcB1_01_lbl 1 "None" 2 "Gym/Home exercise"
. label values ExcB1_01 ExcB1_01_lbl
. tab ExcB1_01
. tab ExcB2_01 HSCRP_cat, row chi2
. tab ExcB1_01 HSCRP_cat, row chi2
. logistic HSCRP_cat ExcB1_01
. logistic HSCRP_cat i.ExcB1_01
. logistic HSCRP_cat i.ExcB2_01
. logistic HSCRP_cat Age i.BMI_cat i.Gender i.ExcB2_01
. logistic HSCRP_cat Age i.BMI_cat i.Gender i.ExcB1_01
. estat gof
. tab DietB13 HSCRP_cat, row chi2
. graph bar (mean)HSCRPmgL, over ( SDemQ10)
. logistic HSCRP_cat i.DietQ2 
. logistic HSCRP_cat i.DietQ2 i.Age BMI_cat Gender
. estat gof, group(10)
. lroc
. logistic HSCRP_cat ReMiBr_mod2
. logistic HSCRP_cat ReMiBr_mod2 i.Age BMI_cat Gender
. estat gof,group(10)
. lroc
. tabstat HSCRPmgL, statistics(n p25 p75 iqr)
. graph bar, over(HSCRPmgL, gap(0) label(labsize(vsmall)))
. graph bar (mean) HSCRPmgL, over(Gender, label(labsize(vsmall))) over(BMI_cat, label(labsize(vsma
ll))) ylabel(, labsize(vsmall))
. tab Gender BMI_cat, cell nofreq
. prtest HSCRP_cat ==0.15







