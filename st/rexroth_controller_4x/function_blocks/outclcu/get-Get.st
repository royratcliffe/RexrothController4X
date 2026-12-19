(* --- Interface --- *)
METHOD PROTECTED Get
VAR
	get_s : bds_outClcU_get_ts;
END_VAR

(* --- Implementation --- *)
get_s        := bds_outClcU_get(signal_e);
uAct_mV_u16  := get_s.uAct_mV_u16;
uSet_mV_u16  := get_s.uSet_mV_u16;
statusDiag_b := get_s.statusDiag_b;
statusApi_e  := get_s.statusApi_e;
