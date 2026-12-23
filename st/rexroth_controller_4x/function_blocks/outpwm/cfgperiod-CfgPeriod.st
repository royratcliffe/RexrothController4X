(* --- Interface --- *)
METHOD CfgPeriod : BOOL
VAR_INPUT
	tiPerd_us_u32 : UDINT;
END_VAR
VAR
	cfgPeriod_s : bds_outPwm_cfgPeriod_ts;
END_VAR

(* --- Implementation --- *)
cfgPeriod_s := bds_outPwm_cfgPeriod(signal_e, tiPerd_us_u32);
statusApi_e := cfgPeriod_s.statusApi_e;
CfgPeriod   := Ok;
