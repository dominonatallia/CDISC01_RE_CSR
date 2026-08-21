/* jenner-check bundle autoexec for prod/tfl/t_ae_rel.sas
   Replaces the Domino-platform domino.sas bootstrap with a plain WORK-library
   setup, a mock ADaM.ADSL and ADaM.ADAE (usubjid/actarm/aerel/aesoc/aedecod,
   using the study's Placebo / Xanomeline Low / High Dose arms), and a mock
   METADATA.T_AE_REL record for the repo's own tfl_metadata macro. */
options obs=100; /* cap input rows for the captured run */

libname adam (work);
libname metadata (work);

data adam.adsl;
  length usubjid $11 actarm $22;
  input usubjid $ actarm $22.;
  datalines;
CDISC01-701 Placebo
CDISC01-702 Placebo
CDISC01-703 Xanomeline_Low_Dose
CDISC01-704 Xanomeline_Low_Dose
CDISC01-705 Xanomeline_High_Dose
CDISC01-706 Xanomeline_High_Dose
;
run;

data adam.adsl;
  set adam.adsl;
  actarm = tranwrd(actarm, "_", " ");
run;

data adam.adae;
  length usubjid $11 actarm $22 aerel $10 aesoc $40 aedecod $40;
  input usubjid $ actarm $22. aerel $ aesoc $ aedecod $;
  datalines;
CDISC01-701 Placebo POSSIBLE Gastrointestinal_disorders Nausea
CDISC01-702 Placebo UNRELATED Nervous_system_disorders Headache
CDISC01-703 Xanomeline_Low_Dose PROBABLE Gastrointestinal_disorders Nausea
CDISC01-704 Xanomeline_Low_Dose DEFINITE Nervous_system_disorders Dizziness
CDISC01-705 Xanomeline_High_Dose POSSIBLE Gastrointestinal_disorders Vomiting
CDISC01-706 Xanomeline_High_Dose UNRELATED Nervous_system_disorders Headache
;
run;

data adam.adae;
  set adam.adae;
  actarm = tranwrd(actarm, "_", " ");
  aesoc = tranwrd(aesoc, "_", " ");
run;

data metadata.t_ae_rel;
  length DisplayName DisplayTitle Title1 Footer1 Footer2 Footer3 Footer4 Footer5 $200;
  DisplayName  = "CDISC01";
  DisplayTitle = "Treatment Emergent Adverse Events";
  Title1       = "Related to Study Treatment, by System Organ Class and Preferred Term";
  Footer1      = "Note: A subject with multiple events in a category is counted once in that category.";
  Footer2      = "Source: ADAE";
  Footer3      = "";
  Footer4      = "";
  Footer5      = "";
run;
