(* --- Interface --- *)
METHOD Get
VAR
	measmt_s : bds_inR_measmt_ts;
END_VAR

(* --- Implementation --- *)
measmt_s  := bds_inR_get(signal_e);
r_ohm_u32 := measmt_s.r_ohm_u32;
status_e  := measmt_s.status_e;
