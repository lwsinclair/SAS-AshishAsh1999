/* Tasks demonstration - Task 1: Statistics -> Correlations
   (Data Analysis 2 - milk composition)
   Measuring linear association between production/composition variables with
   Pearson correlation, then focusing on YIELD against three predictors.

   Adapted: the project's external datafile is not in the repo, so work.milk
   is provisioned from a small inline sample in autoexec.sas; the correlation
   statements below are the project's own. The `milk1` subset (parity > 1) is
   reproduced as in the project. */

/* milk1 subset: cows with parity > 1 (as used by the Tasks demonstration) */
data milk1;
    set work.milk;
    where parity > 1;
run;

/* Task 1: Statistics -> Correlations */
title2 "Task 1: Statistics -> Correlations";

/* A compact correlation matrix for the key production/composition variables.
   The YIELD row reports its association with each of MAX_FLOW, TIME and
   PROTEIN. */
ods select PearsonCorr;
proc corr data=milk1 nosimple;
    var YIELD MAX_FLOW TIME PROTEIN;
run;
title2;
