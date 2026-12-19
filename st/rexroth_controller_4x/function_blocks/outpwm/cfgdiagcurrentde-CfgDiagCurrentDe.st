(* --- Interface --- *)
METHOD CfgDiagCurrentDe : BOOL
VAR_INPUT
	/// Deviation current value when configured for closed-loop control [mA]
	iDe_mA_u16 : UINT;
END_VAR
VAR
	cfgDiagCurrentDe_s : bds_outPwm_cfgDiagCurrentDe_ts;
END_VAR

(* --- Implementation --- *)
cfgDiagCurrentDe_s := bds_outPwm_cfgDiagCurrentDe(signal_e, iDe_mA_u16);
statusApi_e        := cfgDiagCurrentDe_s.statusApi_e;
CfgDiagCurrentDe   := Ok;
