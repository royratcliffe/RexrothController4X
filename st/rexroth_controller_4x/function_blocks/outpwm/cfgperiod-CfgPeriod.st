(* --- Interface --- *)
/// Sets the PWM period in microseconds and returns TRUE on BDS success.
/// BDS limits the range and step size according to the output type.
METHOD CfgPeriod : BOOL
VAR_INPUT
	/// PWM period in microseconds.
	tiPerd_us_u32 : UDINT;
END_VAR
VAR
	cfgPeriod_s : bds_outPwm_cfgPeriod_ts;
END_VAR

(* --- Implementation --- *)
cfgPeriod_s := bds_outPwm_cfgPeriod(signal_e, tiPerd_us_u32);
statusApi_e := cfgPeriod_s.statusApi_e;
CfgPeriod   := Ok;
