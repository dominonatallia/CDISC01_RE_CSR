/* jenner-check bundle autoexec for prod/adam/ADVS.sas
   Replaces the Domino-platform domino.sas bootstrap with a plain WORK-library
   setup and mock SDTM.DM / SDTM.VS sized to what ADSL.sas + ADVS.sas read
   (usubjid/actarm/age/sex from DM; usubjid/vstestcd/vstest/vsstresn/visitnum
   from VS), using the study's Placebo / Xanomeline Low / High Dose arms. */
options obs=100; /* cap input rows for the captured run */

libname sdtm (work);
libname adam (work);

data sdtm.dm;
  length usubjid $11 actarm $22 sex $1;
  input usubjid $ actarm $22. age sex $;
  datalines;
CDISC01-701 Placebo                 62 M
CDISC01-702 Placebo                 55 F
CDISC01-703 Xanomeline_Low_Dose     71 F
CDISC01-704 Xanomeline_High_Dose    64 F
;
run;

data sdtm.dm;
  set sdtm.dm;
  actarm = tranwrd(actarm, "_", " ");
run;

data adam.adsl;
  set sdtm.dm;
run;

data sdtm.vs;
  length usubjid $11 vstestcd $8 vstest $40;
  input usubjid $ visitnum vstestcd $ vstest $ vsstresn;
  datalines;
CDISC01-701 3 SYSBP Systolic_Blood_Pressure 128
CDISC01-701 3 DIABP Diastolic_Blood_Pressure 82
CDISC01-701 3 PULSE Pulse_Rate 74
CDISC01-702 3 SYSBP Systolic_Blood_Pressure 145
CDISC01-702 3 DIABP Diastolic_Blood_Pressure 95
CDISC01-702 3 PULSE Pulse_Rate 88
CDISC01-703 3 SYSBP Systolic_Blood_Pressure 118
CDISC01-703 3 DIABP Diastolic_Blood_Pressure 76
CDISC01-703 3 PULSE Pulse_Rate 66
CDISC01-704 3 SYSBP Systolic_Blood_Pressure 132
CDISC01-704 3 DIABP Diastolic_Blood_Pressure 84
CDISC01-704 3 PULSE Pulse_Rate 70
;
run;

data sdtm.vs;
  set sdtm.vs;
  vstest = tranwrd(vstest, "_", " ");
run;
