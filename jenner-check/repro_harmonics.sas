/* 100 simulated days, built with the harmonic statements from TS_F_ARIMAX_no2.sas */
data sim;
	pi=constant("pi");
	do _n_ = 1 to 100;
		date = '01JAN2020'd + _n_ - 1;
		s4=sin(2*pi*4*_n_/365);
		c4=cos(2*pi*4*_n_/365);
		/* before: harmonic 4 again */
		s5_before=sin(2*pi*4*_n_/365);
		c5_before=cos(2*pi*4*_n_/365);
		/* after: harmonic 5 */
		s5_after=sin(2*pi*5*_n_/365);
		c5_after=cos(2*pi*5*_n_/365);
		output;
	end;
	format date date9.;
run;

title "Before: s5 and c5 against s4 and c4";
proc corr data=sim;
	var s5_before c5_before;
	with s4 c4;
run;

title "After: s5 and c5 against s4 and c4";
proc corr data=sim;
	var s5_after c5_after;
	with s4 c4;
run;
