/* jenner-check bundle autoexec for prod/tfl/t_pop.sas
   Replaces the Domino-platform domino.sas bootstrap with a plain WORK-library
   setup, a mock ADaM.ADSL (usubjid/actarm/age/sex, using the study's
   Placebo / Xanomeline Low / High Dose arms), and a mock METADATA.T_POP
   record -- the repo's own share/macros/tfl_metadata.sas macro reads one
   title/footnote row per program from a METADATA library at runtime, so we
   supply the same shape it expects for &__prog_name = t_pop. */
options obs=100; /* cap input rows for the captured run */

libname adam (work);
libname metadata (work);

data adam.adsl;
  length usubjid $11 trta $22 sex $1;
  input usubjid $ trta $22. age sex $;
  datalines;
CDISC01-701 Placebo                 58 M
CDISC01-702 Placebo                 63 F
CDISC01-703 Xanomeline_Low_Dose     67 F
CDISC01-704 Xanomeline_Low_Dose     72 M
CDISC01-705 Xanomeline_High_Dose    61 F
CDISC01-706 Xanomeline_High_Dose    79 M
CDISC01-707 Placebo                 82 F
CDISC01-708 Xanomeline_High_Dose    69 M
;
run;

data adam.adsl;
  set adam.adsl;
  actarm = tranwrd(trta, "_", " ");
  drop trta;
run;

data metadata.t_pop;
  length DisplayName DisplayTitle Title1 Footer1 Footer2 Footer3 $200;
  DisplayName  = "CDISC01";
  DisplayTitle = "Summary of Populations";
  Title1       = "All Randomized Subjects";
  Footer1      = "Note: Percentages are based on the number of subjects in each age group.";
  Footer2      = "Source: ADSL";
  Footer3      = "";
run;
