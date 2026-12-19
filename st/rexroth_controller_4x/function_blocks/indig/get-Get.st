(* --- Interface --- *)
METHOD Get
VAR_INPUT
END_VAR
VAR
	measmt_s : bds_inDig_measmt_ts;
END_VAR

(* --- Implementation --- *)
measmt_s := bds_inDig_get(signal_e);
stHigh_l := measmt_s.stHigh_l;
status_e := measmt_s.status_e;
