/* COVER PAGE */
/*
This block generates the cover page for the assignment using PROC ODSTEXT. 
It includes assignment title, student details, and Honesty Code declaration.
*/
options nodate nonumber; 
ods escapechar='^';
proc odstext;
p '^{newline 15}';
p "STAT40840 - Final Project" /
style=[font_size= 20pt fontweight=bold just= c];
p "Ashish Mohamed Usman - 24201306" /
style=[font_size= 18pt just= c];
p '^{newline 15}';
p "I have read and understood the Honesty Code and 
have neither received nor given assistance in any way 
with the work contained in this submission." /
style=[font_size= 14pt font_style= italic just= c];
p '^{newline 15}';
p '^{newline 15}';
run;



/* Data Analysis 1 */
options nodate nonumber; 
ods escapechar='^';
proc odstext;
p '^{newline 15}';
p '^{newline 15}';
p "Data Analysis 1" /
style=[font_size= 20pt fontweight=bold just= c];
p "The dataset is sourced from https://data.cso.ie/table/ITM05" /
style=[font_size= 20pt fontweight=bold just= c];

run;


/* Step1. Importing and previewing */
/*
Importing the ITM05 CSV into WORK.itm05_raw and printing the first 5 rows
to verify a successful load and expected column headers.
*/
title1 c=stb bcolor=lightblue height=16pt "Step 1. Import and Preview";
proc import out=work.itm05_raw
    datafile="/home/u64240823/sasuser.v94/STAT40840-DATA/Dataset/ITM05.20250810T170857.csv"
    dbms=csv replace;
    getnames=YES;
run;

proc print data=work.itm05_raw (obs=5);
run;

proc odstext;
    p "Step 1. The dataset is imported into WORK.itm05_raw. The preview confirms a successful load and valid column names." /
        style=[font_face="Times New Roman" font_size=12pt];
run;
title1;

/* Step 2. Preprocessing the data */
/*
Creating WORK.itm05 with appropriate types:
- Keeping Month and Main_Accommodation_Type as character.
- Converting measurement fields to numeric.
- Applying clear labels for reporting.
Printing CONTENTS and a 5-row preview to confirm structure.
*/
title2 c=stb bcolor=lightblue height=16pt "Step 2. Preprocessing the data";
data work.itm05;
    set work.itm05_raw;

    length Main_Accommodation_Type $44;
    Main_Accommodation_Type = strip('Main Accommodation Type'n);

    Overnight_Trips_Thousand = input(compress('Number of Overnight Trips by Fo'n, ', '),  best32.);
    Percent_Trips            = input(compress('Percentage of Overnight Trips b'n,   ' %,'), best32.);
    Nights_Thousand          = input(compress('Number of Nights by Foreign Vis'n,   ', '),  best32.);
    Percent_Nights           = input(compress('Percentage of Nights by Foreign'n,   ' %,'), best32.);
    Avg_Length_Stay          = input(compress('Average Length of Stay of Forei'n,   ', '),  best32.);

    keep Month Main_Accommodation_Type
         Overnight_Trips_Thousand Percent_Trips
         Nights_Thousand Percent_Nights Avg_Length_Stay;

    label
      Month                    = "Month"
      Main_Accommodation_Type  = "Main Accommodation Type"
      Overnight_Trips_Thousand = "Number of Overnight Trips by Foreign Visitors (Thousand)"
      Percent_Trips            = "Percentage of Overnight Trips by Foreign Visitors (%)"
      Nights_Thousand          = "Number of Nights by Foreign Visitors (Thousand)"
      Percent_Nights           = "Percentage of Nights by Foreign Visitors (%)"
      Avg_Length_Stay          = "Average Length of Stay of Foreign Visitors (Nights per trip)";
run;

proc contents data=work.itm05 varnum; run;
proc print    data=work.itm05 (obs=5); run;

proc odstext;
    p "Step 2. WORK.itm05 contains two categorical variables (Month, Main Accommodation Type) and five numeric variables with clear labels for reporting." /
        style=[font_face="Times New Roman" font_size=12pt];
run;
title2;

/* Step 3. Producing overall numerical summaries */
/*
Generating overall descriptive statistics (N, Mean, Median, Min, Max, Std Dev)
for all numeric variables.
*/
title3 c=stb bcolor=lightblue height=16pt "Q3. Overall Numerical Summaries";
proc means data=work.itm05 n mean median min max std maxdec=2;
    var Overnight_Trips_Thousand Nights_Thousand
        Percent_Trips Percent_Nights Avg_Length_Stay;
run;

/* Step 3 - Interpretation */
proc odstext;
    p "Step 3. Interpretation of overall numerical summaries" /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Overnight Trips (Thousand): Mean 174.18 vs Median 91.15 with a wide range (6.50 to 763.60) and large Std Dev 186.94. This indicates strong right skew and a small number of peak observations elevating the mean." /
        style=[font_face="Times New Roman" font_size=12pt];
    p '^{newline}';

    p "Nights (Thousand): Mean 1338.13 vs Median 768.70 with an even wider range (28.80 to 7337.70) and very large Std Dev 1449.73. The distribution is strongly right skewed with substantial variability driven by a few very large months." /
        style=[font_face="Times New Roman" font_size=12pt];
    p '^{newline}';

    p "Percent Trips: Mean 33.33% vs Median 20.55% (range 1.70 to 100.00; Std Dev 34.40). Values up to 100% show periods where one category dominates the total. The mean exceeding the median suggests concentration in select segments." /
        style=[font_face="Times New Roman" font_size=12pt];
    p '^{newline}';

    p "Percent Nights: Mean 33.33% vs Median 18.90% (range 1.00 to 100.00; Std Dev 33.53). This follows a similar pattern to Percent Trips, with occasional full dominance and overall concentration in a few categories or months." /
        style=[font_face="Times New Roman" font_size=12pt];
    p '^{newline}';

    p "Average Length of Stay (Nights): Mean 9.90 vs Median 8.05 (range 3.30 to 56.00; Std Dev 6.75). Typical stays cluster around 8 to 10 nights, with a small number of very long stays inflating the mean, indicating mild right skew." /
        style=[font_face="Times New Roman" font_size=12pt];
    p '^{newline}';

    p "Overall: Core trip and night counts are right skewed with high variability. Percentages show dominance effects in some periods, and average stay length is generally moderate with occasional long stay outliers." /
        style=[font_face="Times New Roman" font_size=12pt];
run;
title3;

/* Step 4. Producing summaries by accommodation type */
title4 c=stb bcolor=lightblue height=16pt "Step 4. By Accommodation Type Numerical Summaries";
proc means data=work.itm05 n mean median min max std maxdec=2;
    class Main_Accommodation_Type;
    var Overnight_Trips_Thousand Nights_Thousand
        Percent_Trips Percent_Nights Avg_Length_Stay;
run;

/* Step 4 Interpretation */
proc odstext;
    p "Step 4. Interpretation of summaries by accommodation type" /
        style=[font_face="Times New Roman" font_size=12pt];

    p "For the overall category of all types of accommodation, the mean number of overnight trips is approximately 523 thousand, with a mean stay length of 7.64 nights. This category represents the aggregated monthly totals and is primarily useful for understanding overall trends rather than comparisons between types." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Friends, relatives or own property accommodations have a mean trip volume of 211 thousand and an average stay length of 8.58 nights. These stays are moderately long and account for a substantial proportion of total trips and nights." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Guest houses and bed and breakfasts have a much smaller mean trip count of around 25 thousand, with average stays of 6.80 nights. This indicates they host fewer visitors and the stays are generally short to moderate in duration." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Hotels and conference centres attract a higher mean of 226 thousand trips but have the shortest average stays at 4.44 nights. This reflects their role in short-stay tourism and business travel." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Other private tourism accommodation not elsewhere classified records a mean trip count of 34 thousand, with the longest and most variable stays averaging 19.01 nights and extending up to 56 nights. This suggests a smaller but distinct segment characterised by extended visits." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Self-catering or rented houses receive a mean of 26 thousand trips with average stays of 12.92 nights, placing them between moderate and long-stay categories. This aligns with their appeal for independent travel and longer holiday arrangements." /
        style=[font_face="Times New Roman" font_size=12pt];
run;
title4;


/* Step 5. Producing categorical summaries with grouped months (by quarter) */
/* Extracting month name from values like "2023 January" and mapping to quarters */
data work.itm05_quarter;
    set work.itm05;
    length MonthName $9 Quarter $2;
    MonthName = scan(Month, 2, ' '); /* gets "January" from "2023 January" */
    select (lowcase(MonthName));
        when ('january','february','march')   Quarter = 'Q1';
        when ('april','may','june')           Quarter = 'Q2';
        when ('july','august','september')    Quarter = 'Q3';
        when ('october','november','december')Quarter = 'Q4';
        otherwise Quarter = '';
    end;
run;

/* One-way frequency */
title5 c=stb bcolor=lightblue height=16pt "Step 5a. Frequency - Main Accommodation Type";
proc freq data=work.itm05_quarter;
    tables Main_Accommodation_Type;
run;
title5;


/* Contingency table: Type × Quarter */
title6 c=stb bcolor=lightblue height=16pt "Step 5b. Contingency Table - Type × Quarter";
proc freq data=work.itm05_quarter;
    tables Main_Accommodation_Type*Quarter;
run;
/* Interpretation */
proc odstext;
    p "Step 5. Categorical summaries" /
      style=[font_face="Times New Roman" font_size=12pt];

    p "The one-way frequency table shows that each accommodation type appears exactly 30 times in the dataset, including the aggregate category. This indicates a balanced representation across categories and months." /
      style=[font_face="Times New Roman" font_size=12pt];

    p '^{newline}';

    p "The contingency table by quarter demonstrates an even split for every accommodation type: 9 observations in Q1, 9 in Q2, 6 in Q3, and 6 in Q4, summing to 30 per type. This uniform allocation suggests no seasonal over-representation for any specific accommodation category." /
      style=[font_face="Times New Roman" font_size=12pt];
run;

title6;


/* Step 6. Creating graphs */
/*
Visualising the key distributions and patterns:
- Histogram with kernel density for Overnight_Trips_Thousand.
- Boxplot of Avg_Length_Stay by Main_Accommodation_Type (excluding the aggregate).
- Monthly trend line for the "All types of accommodation" series.
*/

title7 c=stb bcolor=lightblue height=16pt "Step 6a. Distribution of Overnight Trips (Thousands)";
proc sgplot data=work.itm05;
    histogram Overnight_Trips_Thousand;
    density   Overnight_Trips_Thousand / type=kernel;
    xaxis label="Trips (Thousands)";
    yaxis label="Count";
run;

/* Step 6a Interpretation */
proc odstext;
    p "Step 6a. Distribution of Overnight Trips (Thousands)" / 
        style=[font_face="Times New Roman" font_size=12pt];
    p "1. The distribution is highly right-skewed, with the majority of values concentrated at low trip counts." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "2. A small number of months record exceptionally high trip volumes, producing a long upper tail." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "3. The kernel density curve confirms a single main peak in the lower range, followed by a gradual decline." /
        style=[font_face="Times New Roman" font_size=12pt];
    p '^{newline}';
    
title7;

title8 c=stb bcolor=lightblue height=16pt "Step 6b. Average Length of Stay by Accommodation Type";
proc sgplot data=work.itm05;
    where Main_Accommodation_Type ^= "All types of accommodation";
    vbox Avg_Length_Stay / category=Main_Accommodation_Type;
    yaxis label="Length of Stay (Nights)";
    xaxis label="Main Accommodation Type";
run;

/* Step 6b Interpretation */

proc odstext;
    p "Q6b. Average Length of Stay by Accommodation Type" /
        style=[font_face="Times New Roman" font_size=12pt];
    p "1. Hotels and guest houses show the shortest stays, generally around 4-7 nights." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "2. Friends/relatives/own property tend to have moderately longer stays, averaging 8-9 nights." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "3. Self-catering and other private tourism accommodations have the longest and most variable stays, with some extreme outliers above 50 nights." /
        style=[font_face="Times New Roman" font_size=12pt];
    p '^{newline}';

title8;
title1 c=stb bcolor=lightblue height=16pt "Q6c. Monthly Trend Overnight Trips (All Types of Accommodation)";
proc sgplot data=work.itm05;
    where Main_Accommodation_Type = "All types of accommodation";
    series x=Month y=Overnight_Trips_Thousand / lineattrs=(thickness=2);
    xaxis discreteorder=data label="Month";
    yaxis label="Total Trips (Thousands)";
run;


/* Step 6 Interpretation */
proc odstext;
  p "Step 6c. Monthly Trend - Overnight Trips (All Types of Accommodation)" /
        style=[font_face="Times New Roman" font_size=12pt];
    p "1. Trip volumes display a clear seasonal pattern, peaking during summer months, particularly in August." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "2. The lowest volumes occur in winter months such as January and February." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "3. The pattern is consistent across multiple years, suggesting stable and recurring seasonality in tourism demand." /
        style=[font_face="Times New Roman" font_size=12pt];
run;
title1;
  




/* Step 7. Producing a focused univariate snapshot (trimmed output) */
/*
Running PROC UNIVARIATE for Avg_Length_Stay and restricting output
to BasicMeasures, Quantiles, and ExtremeObs for a concise summary.
*/
title2 c=stb bcolor=lightblue height=16pt "Step 7. Univariate Snapshot Average Length of Stay";
proc univariate data=work.itm05;
    var Avg_Length_Stay;
    ods select BasicMeasures Quantiles ExtremeObs;
run;

/* Step 7 Interpretation */
proc odstext;
    p "Step7. Univariate Snapshot - Average Length of Stay" /
        style=[font_face="Times New Roman" font_size=12pt];
        p '^{newline}';
    p "1. The average length of stay is approximately 9.90 nights, with a median of 8.05 nights, indicating a slight right-skew in the distribution." /
        style=[font_face="Times New Roman" font_size=12pt];
        p '^{newline}';
    p "2. The interquartile range (5.10 nights) shows that 50% of stays fall between 6.25 and 11.35 nights, suggesting moderate variability for most observations." /
        style=[font_face="Times New Roman" font_size=12pt];
        p '^{newline}';
    p "3. A small number of extreme cases extend up to 56 nights, while the shortest recorded stays are around 3.3 nights." /
        style=[font_face="Times New Roman" font_size=12pt];
        p '^{newline}';
    p "4. The 95th percentile value of 21.65 nights highlights a long upper tail caused by these extended-stay outliers." /
        style=[font_face="Times New Roman" font_size=12pt];
        
        
run;
title2;

/* Summary and Conclusion of data analysis 1 */
options nodate nonumber; 
ods escapechar='^';
proc odstext;
p '^{newline 15}';
p "Summary & Conclusion" /
style=[font_size= 20pt fontweight=bold just= c];

run;

proc odstext;
	p '^{newline}';
    p "The analysis of the ITM05 dataset highlights clear seasonal patterns in foreign visitor behaviour. Overnight trips and total nights are highest during the summer months, particularly in July and August, and lowest in the winter period. The distribution of trip counts and nights is right skewed, with a small number of months recording exceptionally high values." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Accommodation type plays a key role in shaping travel patterns. Hotels and guesthouses are associated with shorter stays, while self catering properties and other private tourism accommodation tend to attract longer stays, often exceeding two weeks. Friends or relatives' accommodation shows moderate stay durations." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Percentage shares of trips and nights indicate that certain accommodation types dominate in specific months, sometimes accounting for the full share in a category. This suggests concentration of demand in limited segments during peak travel periods." /
        style=[font_face="Times New Roman" font_size=12pt];

    p "Overall, the findings reflect a tourism market driven by seasonality, with strong summer peaks, a clear split between short-stay and long-stay accommodation types, and variability in demand across the year." /
        style=[font_face="Times New Roman" font_size=12pt];
run;
title1;

/* Data Analysis 2 */
options nodate nonumber; 
ods escapechar='^';
proc odstext;
p '^{newline 15}';
p "Data Analysis 2" /
style=[font_size= 20pt fontweight=bold just= c];

run;

/* Q1. Importing and previewing */

/* Importing the milk composition dataset into WORK.milk */
title1 c=stb bcolor=lightblue height=16pt "Q1. Importing and Previewing";

proc import out=work.milk
    datafile="/home/u64240823/my_shared_file_links/u64181386/Datasets/milk_composition.csv"
    dbms=csv replace;
    getnames=YES;
run;
/* Printing the first 5 observations and the first 4 variables */
proc print data=work.milk(obs=5);
    var parity DIM TRT yield;
run;

/* Using PROC CONTENTS to display variable details in creation order*/
proc contents data=work.milk 
order=varnum;
run;

/* Interpretation */
proc odstext;
    p "Q1. Importing the milk composition dataset into WORK.milk and previewing the first 5 rows with parity, DIM, TRT, and yield variables." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "Using PROC CONTENTS for printing only the variables table confirms the names and formats in creation order." /
        style=[font_face="Times New Roman" font_size=12pt];
run;

title1;

/* Q2. Calculating descriptive statistics for yield */

/* Using PROC MEANS for calculating mean, standard deviation, minimum, and maximum of yield */
title2 c=stb bcolor=lightblue height=16pt "Q2. Calculating descriptive statistics for Yield";

proc means data=work.milk mean stddev min max maxdec=2;
    var yield;
run;

/* Interpretation */
proc odstext;
    p "Q2. Calculating the descriptive statistics for yield shows the mean, standard deviation, minimum, and maximum rounded to two decimals." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "The mean yield is 11.89 kg per milking." /
        style=[font_face="Times New Roman" font_size=12pt];
run;

title2;

/* Q3. Conducting univariate analysis of Days in Milk (DIM) */

title3 c=stb bcolor=lightblue height=16pt "Q3. Conducting Univariate Analysis of DIM";

/* Producing summary tables and histogram for DIM */
ods select BasicMeasures Quantiles ExtremeObs Histogram;
proc univariate data=work.milk;
    var DIM;
    histogram DIM;
run;

/* Interpretation */
proc odstext;
    p "Q3. The univariate analysis of Days in Milk (DIM) shows a mean of 152.70 days, with a median of 149 days and a mode of 103 days." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "Values range from 22 days to 271 days, with an interquartile range of 88 days (Q1 = 109, Q3 = 197). This means that half of the cows are between 109 and 197 days in milk." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "The standard deviation of 54.90 days indicates moderate variability, with extreme low observations around 22-29 days and high extremes up to 264-271 days." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "The histogram shows a relatively symmetric distribution with most DIM values between 80 and 220 days. The tallest bars occur in the mid-range, indicating that most cows are in the middle stages of lactation, while fewer cows are at the early or late stages." /
        style=[font_face="Times New Roman" font_size=12pt];
run;


title3;

/* Q4. Creating new variable par and producing grouped summary statistics */

/* Creating new variable par based on parity */
title4 c=stb bcolor=lightblue height=16pt "Q4. Creating par variable and summarising protein by TRT and par";

data work.milk;
    set work.milk;
    if parity = 1 then par = 1;
    else if parity > 1 then par = 2;
run;

/* Producing grouped summary statistics for protein by TRT and par */
proc means data=work.milk mean stddev min max maxdec=2;
    class TRT par;
    var protein;
run;

/* Interpretation */
proc odstext;
    p "Q4. Creating the new variable par assigns cows with parity = 1 to par = 1 and all parities greater than 1 to par = 2." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "The summary statistics table shows the mean, standard deviation, minimum, and maximum protein content for each combination of treatment and par." /
        style=[font_face="Times New Roman" font_size=12pt];
    p "The group with the greatest mean protein content is PRG with par = 1, having a mean protein content of 3.92 percent." /
        style=[font_face="Times New Roman" font_size=12pt];
run;

title4;




/* Q5. Testing for a difference in mean yield between par=1 and par=2 */

/* Stating hypotheses and settings */
/* H0: mu1 = mu2  (stating equal mean yield for par=1 and par=2) */
/* H1: mu1 != mu2  (stating different mean yield for par=1 and par=2) */
/* Using alpha = 0.01 */

/* Checking normality by group using PROC UNIVARIATE */
title5 c=stb bcolor=lightblue height=16pt "Q5. Testing mean yield difference between par groups";

ods select BasicMeasures Quantiles ExtremeObs TestsForNormality QQPlot;
proc univariate data=work.milk normal;
    class par;
    var yield;
    qqplot yield / normal(mu=est sigma=est color=red l=1);
run;

/* Running the independent two sample t test with plots */
proc ttest data=work.milk sides=2 alpha=0.01 plots=all;
    class par;
    var yield;
run;

/* Interpretation */
proc odstext;
    p "Q5. Hypothesis: H0: mu1 = mu2. H1: mu1 != mu2. Using alpha = 0.01." /
      style=[font_face='Times New Roman' font_size=12pt];

    p "Checking the Assumptions: Inspecting normality within each group using Shapiro-Wilk and Q Q plots. Both groups are showing p values < 0.01, indicating departures from normality, while the Q Q plots are showing approximate linearity with tail deviations. Using the large sample sizes for supporting the t test. Checking equality of variances using the Folded F test and obtaining p < 0.0001, so using the Satterthwaite method." /
      style=[font_face='Times New Roman' font_size=12pt];

    p "Running the test: Par = 1: n = 301, mean = 9.15, SD = 2.11. Par = 2: n = 1414, mean = 12.47, SD = 3.46. The mean difference (1 - 2) is -3.31. The Satterthwaite t test gives t(692.6) = -21.72 with p < 0.0001. The 99 percent confidence interval for the mean difference is (-3.71, -2.92)." /
      style=[font_face='Times New Roman' font_size=12pt];

    p "Comment on the plots: The grouped histograms with normal and kernel overlays are showing a higher centre and wider spread for par = 2. The boxplots are showing a higher median and more high outliers for par = 2. The Q Q plots are showing mild tail departures but acceptable linearity in the centre. The mean-difference interval plot is not crossing zero, matching the test result." /
      style=[font_face='Times New Roman' font_size=12pt];

    p "Conclusion: At alpha = 0.01, rejecting H0 and concluding that the mean yield differs between groups. Cows with par > 1 have a higher mean yield than cows with par = 1 by about 3.31 units on average, with the 99 percent confidence interval from 2.92 to 3.71." /
      style=[font_face='Times New Roman' font_size=12pt];
run;

title5;



/* Q6. Creating subset milk1 and printing selected observations */

/* Creating milk1 subset containing only cows with parity > 1 */
title6 c=stb bcolor=lightblue height=16pt "Q6. Printing only observations from 20 to 25 and the first 4 variables in milk1";
data milk1;
    set milk;
    where parity > 1;
run;

/* Printing observations 20 to 25 with only first 4 variables */
proc print data=milk1 (obs=25 firstobs=20);
    var parity DIM TRT yield;
run;

ods escapechar='^';
proc odstext;
p '^{newline}';
p "From the displayed observations, the highest days in milk (DIM) is 194, which occurs in row 20." /
  style=[font_face="Times New Roman" font_size=12pt just=l];
run;

title6;

/* Q7. Calculating mean somatic cell count for milk1 and subset with TS < 12 */
title7 c=stb bcolor=lightblue height=16pt "Q7. Finding the mean somatic cell count for the whole milk1 dataset and for a subset with total solids (TS) lower than 12";

/* Mean SCC for whole milk1 dataset */
proc means data=milk1 mean maxdec=2;
    var SCC;
run;

/* Creating subset with TS < 12 */
data milk1_lowTS;
    set milk1;
    where TS < 12;
run;

/* Mean SCC for subset with TS < 12 */
proc means data=milk1_lowTS mean maxdec=2;
    var SCC;
run;

ods escapechar='^';
proc odstext;
p '^{newline}';
p "For the milk1 dataset, the mean somatic cell count (SCC) is 150.87. 
For the subset of milk1 where total solids (TS) are lower than 12, the mean SCC is 118.69. 
This indicates that cows with lower total solids tend to have a lower average somatic cell count compared to the overall group." /
  style=[font_face="Times New Roman" font_size=12pt just=l];
run;

title7;

/* Q8. Summarising casein by parity */
title8 c=stb bcolor=lightblue height=16pt "Q8. Summary statistics for casein by parity (milk1)";
proc means data=milk1 n mean std min max maxdec=2;
    class parity;
    var CASEIN;
run;

ods escapechar='^';
proc odstext;
p '^{newline}';
p "Casein means are near 3.04-3.05 for parities 2-4 with moderate variability. Means decline for higher parities, with the lowest mean at parity 8 (2.62). Variability stays below 0.45 across groups." /
  style=[font_face="Times New Roman" font_size=12pt just=l];
run;
title8;


/* Q9. Creating a boxplot of max flow by treatment */
title9 c=stb bcolor=lightblue height=14pt "Q9. Boxplot of max flow by treatment";
proc sgplot data=milk1;
    vbox MAX_FLOW / category=TRT;
    xaxis label="Treatment";
    yaxis label="Max Flow (kg/min)";
run;

ods escapechar='^';
proc odstext;
p '^{newline}';
p "The boxplot is showing higher medians for SUB and WC than PRG, with SUB and WC also displaying wider IQRs. Outliers appear in all treatments, mainly on the upper side, indicating occasional very high max flow values." /
  style=[font_face="Times New Roman" font_size=12pt just=l];
run;
title9;

/* Tasks demonstration */
options nodate nonumber; 
ods escapechar='^';
proc odstext;
p '^{newline 15}';
p "Tasks demonstration" /
style=[font_size= 20pt fontweight=bold just= c];

run;

/* ---------- Report header ---------- */
title1 c=stb bcolor=lightblue height=16pt "Tasks Demonstration: Statistics Tasks on milk1";

/* Brief introduction */
proc odstext;
  p "This report is summarising two Statistics tasks from SAS OnDemand and is demonstrating their main functions on the milk1 dataset." /
    style=[font_face='Times New Roman' font_size=12pt];
run;


/* ===========================================================
   TASK 1: Statistics -> Correlations
   Purpose: measuring linear association between numeric variables
   Main functions: printing a correlation matrix, focusing on a target variable
   =========================================================== */


title2 c=stb bcolor=lightblue height=14pt "Task 1: Statistics -> Correlations";

/* Purpose */
proc odstext;
  p "Purpose: Measuring linear association between numeric variables using Pearson correlation and reporting p values." /
    style=[font_face='Times New Roman' font_size=12pt];
  p "Main functions: Printing a correlation matrix for selected variables and focusing on correlations with a chosen target variable." /
    style=[font_face='Times New Roman' font_size=12pt];
run;

/* Printing a compact correlation matrix for key variables */
ods select PearsonCorr;       /* selecting the main correlation table */
proc corr data=milk1 nosimple;
    var YIELD MAX_FLOW TIME PROTEIN;
run;

/* Focusing on a target variable YIELD using WITH */
ods select PearsonCorr;
proc corr data=milk1 nosimple;
    var YIELD;
    with MAX_FLOW TIME PROTEIN;
run;

/* output */
proc odstext;
  p "Findings: Using N = 1414. The strongest positive association with YIELD is TIME (r = 0.51265, p < 0.0001). PROTEIN has a moderate negative association with YIELD (r = -0.45382, p < 0.0001). MAX_FLOW has a weak positive association with YIELD (r = 0.17697, p < 0.0001). MAX_FLOW and PROTEIN are not associated with each other (r = -0.01693, p = 0.5248). The targeted table confirms these patterns for YIELD against the three predictors." /
    style=[font_face='Times New Roman' font_size=12pt];
run;


/* ===========================================================
   TASK 2: Statistics -> Distribution Analysis (UNIVARIATE)
   Purpose: summarising a numeric distribution and visualising its shape
   Main functions: printing basic measures, quantiles, extreme observations,
                   producing a histogram and a CDF plot
   =========================================================== */

title2 c=stb bcolor=lightblue height=14pt "Task 2: Statistics -> Distribution Analysis";

/* Purpose */
proc odstext;
  p "Purpose: Summarising a numeric variable and visualising its distribution using core univariate tables and plots." /
    style=[font_face='Times New Roman' font_size=12pt];
  p "Main functions: Printing basic measures, quantiles, and extreme observations, and producing a histogram and a CDF plot for the chosen variable." /
    style=[font_face='Times New Roman' font_size=12pt];
run;

/* Keeping the main univariate tables for YIELD */
ods select BasicMeasures Quantiles ExtremeObs;  /* selecting the key tables */
proc univariate data=milk1;
    var YIELD;
run;

/* Producing key plots for YIELD */
ods select Histogram CDFPlot;                   /* selecting the main plots */
proc univariate data=milk1 noprint;
    histogram YIELD;
    inset n = 'Number of cows:' / position=ne;
    cdfplot YIELD;
run;

/* output */
proc odstext;
  p "Findings: For YIELD in milk1, the mean is 12.47 and the median is 12.10 with a standard deviation of 3.46. The interquartile range is 4.20 with Q1 = 10.2 and Q3 = 14.4. The range is 1.7 to 31.3. Upper quantiles are 95th = 18.9 and 99th = 21.6. Extreme observations include 1.7, 2.2, 2.8, 2.9, 3.2 at the lower end and 23.9, 24.1, 24.2, 28.1, 31.3 at the upper end." /
    style=[font_face='Times New Roman' font_size=12pt];
  p "Plot discussion: The histogram is showing right skew with most observations between roughly 8 and 16 and a long upper tail beyond 20. The CDF is rising steeply in the 10 to 15 range, confirming that most cows fall in this band, and is flattening near the upper tail where a small fraction of cows reach very high yields." /
    style=[font_face='Times New Roman' font_size=12pt];
run;


/* ---------- Short concluding note ---------- */
title2;
proc odstext;
  p "Conclusion. The Correlations task is identifying and quantifying pairwise associations among production and composition variables. The Distribution Analysis task is summarising centre, spread, and tail behaviour for yield and is visualising its distribution with standard plots. The code is commenting each step, and the output tables and plots are shown here for the demonstration." /
    style=[font_face='Times New Roman' font_size=12pt];
run;

title1;

