/* Q1 + Q4 (Data Analysis 2 - milk composition)
   Importing the milk dataset, deriving the parity group `par`, and
   summarising protein by treatment and par with PROC MEANS.

   Adapted: the project's external datafile path
     /home/.../Datasets/milk_composition.csv
   is not in the repo, so work.milk is provisioned from a small inline sample
   in autoexec.sas (same columns and value shape). The analysis statements
   below are the project's own. */
title1 "Q1. Previewing the milk dataset";
proc print data=work.milk(obs=5);
    var parity DIM TRT yield;
run;

proc contents data=work.milk order=varnum;
run;
title1;

/* Q4. Creating new variable par and producing grouped summary statistics */
title4 "Q4. Creating par variable and summarising protein by TRT and par";
data work.milk;
    set work.milk;
    if parity = 1 then par = 1;
    else if parity > 1 then par = 2;
run;

proc means data=work.milk mean stddev min max maxdec=2;
    class TRT par;
    var protein;
run;
title4;
