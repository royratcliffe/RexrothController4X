(* --- Interface --- *)
METHOD Get
VAR_INPUT
END_VAR
VAR
	frqMeasmt_s : bds_inPwm_frqMeasmt_ts;
END_VAR

(* --- Implementation --- *)
frqMeasmt_s        := bds_inPwm_getFrq(signal_e);
frq_dHz_u32        := frqMeasmt_s.frq_dHz_u32;
dutyCyc_permil_u16 := frqMeasmt_s.dutyCyc_perml_u16;
cntPls_u32         := frqMeasmt_s.cntPls_u32;
status_e           := frqMeasmt_s.status_e;
