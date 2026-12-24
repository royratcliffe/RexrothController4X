(* --- Interface --- *)
/// Selects the PWM control mode. Closed-loop current control requires a
/// proportional output with current measurement. Returns TRUE on BDS success.
{attribute 'analysis' := '-62'}
METHOD CfgMode : BOOL
VAR_INPUT
	mode_e : bds_outPwm_cfgMode_te;
END_VAR
VAR
	cfgMode_s : bds_outPwm_cfgMode_ts;
END_VAR

(* --- Implementation --- *)
cfgMode_s   := bds_outPwm_cfgMode(signal_e, mode_e);
statusApi_e := cfgMode_s.statusApi_e;
CfgMode     := Ok;
