(* --- Interface --- *)
METHOD Get
VAR
	tiBufd_s : bds_inPha_tiBufd_ts;
END_VAR

(* --- Implementation --- *)
tiBufd_s := bds_inPha_getTiBufd(signal_e, ADR(tiBufdMeasmt_s));
status_e := tiBufd_s.status_e;
