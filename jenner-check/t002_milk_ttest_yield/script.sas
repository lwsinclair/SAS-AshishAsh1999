/* Q5 (Data Analysis 2 - milk composition)
   Independent two-sample t-test of mean yield between parity groups:
     H0: mu1 = mu2   H1: mu1 != mu2   (alpha = 0.01)

   Adapted: the project's external datafile is not in the repo, so work.milk
   is provisioned from a small inline sample in autoexec.sas; the test
   statements below are the project's own. */

/* Deriving the parity group used as the class variable */
data work.milk;
    set work.milk;
    if parity = 1 then par = 1;
    else if parity > 1 then par = 2;
run;

/* Q5. Testing for a difference in mean yield between par=1 and par=2 */
title5 "Q5. Testing mean yield difference between par groups";
ods graphics off;
proc ttest data=work.milk sides=2 alpha=0.01;
    class par;
    var yield;
run;
title5;
