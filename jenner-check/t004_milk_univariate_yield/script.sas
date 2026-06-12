/* Tasks demonstration - Task 2: Distribution Analysis (UNIVARIATE)
   (Data Analysis 2 - milk composition)
   Summarising the YIELD distribution for the milk1 subset (parity > 1) using
   the core univariate tables: BasicMeasures, Quantiles, ExtremeObs.

   Adapted: the project's external datafile is not in the repo, so work.milk
   is provisioned from a small inline sample in autoexec.sas; the univariate
   statements below are the project's own. */

/* milk1 subset: cows with parity > 1 */
data milk1;
    set work.milk;
    where parity > 1;
run;

/* Task 2: Distribution Analysis - key univariate tables for YIELD */
title2 "Task 2: Statistics -> Distribution Analysis";
ods select BasicMeasures Quantiles ExtremeObs;
proc univariate data=milk1;
    var YIELD;
run;
title2;
