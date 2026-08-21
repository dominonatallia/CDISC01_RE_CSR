/*****************************************************************************\
* Program              : ADAE.sas
* Purpose              : Create ADaM ADAE dummy dataset
* Source               : prod/adam/ADAE.sas (jenner-check bundle: domino.sas
*                         setup replaced by autoexec.sas mock libraries/data)
\*****************************************************************************/

data adae;
	merge adam.adsl sdtm.ae (in = ae);
		by usubjid;
	if ae;
	if 1 <= aestdy < 13 then visitnum = 3;
	else if 13 <= aestdy < 161 then visitnum = 4;
	else if 162 <= aestdy then visitnum = 12;
run;

proc sort data = adae out = adae_s;
	by usubjid visitnum;
run;

proc sort data = sdtm.ex out = ex_s;
	by usubjid visitnum;
run;

data adam.adae;
	merge adae_s (in = ae) ex_s;
	by usubjid visitnum;
	if ae;
run;

proc print data = adam.adae; run;
