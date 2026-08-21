/* jenner-check bundle autoexec for prod/tfl/t_vscat.sas
   Replaces the Domino-platform domino.sas bootstrap with a plain WORK-library
   setup, a mock ADaM.ADVS (usubjid/visitnum/actarm/vstest/vstestcd/vsstresn,
   using the study's Placebo / Xanomeline Low / High Dose arms and the
   SYSBP/DIABP/PULSE vital signs tested downstream), and a mock
   METADATA.T_VSCAT record for the repo's own tfl_metadata macro. */
options obs=100; /* cap input rows for the captured run */

libname adam (work);
libname metadata (work);

data adam.advs;
  length usubjid $11 actarm $22 vstestcd $8 vstest $32;
  input usubjid $ actarm $22. visitnum vstestcd $ vstest $ vsstresn;
  datalines;
CDISC01-701 Placebo                 3 SYSBP Systolic 128
CDISC01-701 Placebo                 3 DIABP Diastolic 82
CDISC01-701 Placebo                 3 PULSE Pulse 74
CDISC01-702 Placebo                 3 SYSBP Systolic 148
CDISC01-702 Placebo                 3 DIABP Diastolic 96
CDISC01-702 Placebo                 3 PULSE Pulse 104
CDISC01-703 Xanomeline_Low_Dose     4 SYSBP Systolic 85
CDISC01-703 Xanomeline_Low_Dose     4 DIABP Diastolic 55
CDISC01-703 Xanomeline_Low_Dose     4 PULSE Pulse 58
CDISC01-704 Xanomeline_High_Dose    4 SYSBP Systolic 118
CDISC01-704 Xanomeline_High_Dose    4 DIABP Diastolic 78
CDISC01-704 Xanomeline_High_Dose    4 PULSE Pulse 68
;
run;

data adam.advs;
  set adam.advs;
  actarm = tranwrd(actarm, "_", " ");
run;

data metadata.t_vscat;
  length DisplayName DisplayTitle Title1 Footer1 Footer2 Footer3 $200;
  DisplayName  = "CDISC01";
  DisplayTitle = "Categorical Summary of Vital Signs";
  Title1       = "Post-Baseline Values Meeting Criteria of Interest";
  Footer1      = "Note: Denominator is the number of subjects with post-baseline vital signs results.";
  Footer2      = "Source: ADVS";
  Footer3      = "";
run;
