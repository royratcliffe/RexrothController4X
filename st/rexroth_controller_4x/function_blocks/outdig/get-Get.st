(* --- Interface --- *)
METHOD PROTECTED Get
VAR
	get_s : bds_outDig_get_ts;
END_VAR

(* --- Implementation --- *)
get_s        := bds_outDig_get(signal_e);
stFlgEna_l   := get_s.stFlgEna_l;
iAct_mA_u16  := get_s.iAct_mA_u16;
statusDiag_b := get_s.statusDiag_b;
statusApi_e  := get_s.statusApi_e;
