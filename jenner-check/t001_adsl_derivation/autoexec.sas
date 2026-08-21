/* jenner-check bundle autoexec for prod/adam/ADSL.sas
   The real domino.sas is a Domino-platform bootstrap (%sysget of DOMINO_*
   env vars, libnames to /mnt/data etc). We replace it here with a plain
   WORK-library setup and a small mock of SDTM.DM sized to what ADSL.sas
   actually reads (usubjid/actarm/age/sex), using the study's own
   Placebo / Xanomeline Low Dose / Xanomeline High Dose arm convention. */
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
CDISC01-704 Xanomeline_Low_Dose     68 M
CDISC01-705 Xanomeline_High_Dose    64 F
CDISC01-706 Xanomeline_High_Dose    77 M
CDISC01-707 Placebo                 59 F
CDISC01-708 Xanomeline_High_Dose    73 M
;
run;

data sdtm.dm;
  set sdtm.dm;
  actarm = tranwrd(actarm, "_", " ");
run;
