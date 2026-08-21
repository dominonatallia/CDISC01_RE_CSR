/*****************************************************************************\
* Program              : ADSL.sas
* Purpose              : Create ADaM ADSL dummy dataset
* Source               : prod/adam/ADSL.sas (jenner-check bundle: domino.sas
*                         setup replaced by autoexec.sas mock libraries/data)
\*****************************************************************************/

data adam.adsl;
	set sdtm.dm;
run;

proc print data = adam.adsl; run;
