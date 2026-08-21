/*****************************************************************************\
* Program              : ADVS.sas
* Purpose              : Create ADaM ADVS dummy dataset
* Source               : prod/adam/ADVS.sas (jenner-check bundle: domino.sas
*                         setup replaced by autoexec.sas mock libraries/data)
\*****************************************************************************/

data adam.advs;
	merge adam.adsl sdtm.vs (in = v);
		by usubjid;
	if v;
run;

proc print data = adam.advs; run;
