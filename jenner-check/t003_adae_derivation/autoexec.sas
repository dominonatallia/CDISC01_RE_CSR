/* jenner-check bundle autoexec for prod/adam/ADAE.sas
   Replaces the Domino-platform domino.sas bootstrap with a plain WORK-library
   setup and mock SDTM.DM / SDTM.AE / SDTM.EX sized to what ADSL.sas and
   ADAE.sas actually read (usubjid/actarm from DM; usubjid/aestdy from AE;
   usubjid/visitnum from EX), using the Placebo / Xanomeline Low / High Dose
   arm convention. */
options obs=100; /* cap input rows for the captured run */

libname sdtm (work);
libname adam (work);

data sdtm.dm;
  length usubjid $11 actarm $22;
  input usubjid $ actarm $22.;
  datalines;
CDISC01-701 Placebo
CDISC01-702 Xanomeline Low Dose
CDISC01-703 Xanomeline High Dose
;
run;

data adam.adsl;
  set sdtm.dm;
run;

/* AESTDY buckets: 1-12 -> visitnum 3, 13-160 -> visitnum 4, >=162 -> visitnum 12 */
data sdtm.ae;
  length usubjid $11;
  input usubjid $ aestdy;
  datalines;
CDISC01-701 5
CDISC01-702 40
CDISC01-703 180
;
run;

data sdtm.ex;
  length usubjid $11;
  input usubjid $ visitnum exdose;
  datalines;
CDISC01-701 3 54
CDISC01-702 4 81
CDISC01-703 12 81
;
run;
