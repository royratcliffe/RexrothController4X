(* --- Interface --- *)
METHOD Get
VAR_INPUT
END_VAR
VAR
	measmt_s : bds_inI_measmt_ts;
END_VAR

(* --- Implementation --- *)
measmt_s  := bds_inI_get(signal_e);
i_uA_u16  := measmt_s.i_uA_u16;
stShunt_e := measmt_s.stShunt_e;
status_e  := measmt_s.status_e;
