(* --- Interface --- *)
/// Sets the current deviation threshold in closed-loop mode. BDS reports an
/// out-of-range fault after debounce but does not switch off the output.
/// Returns TRUE on BDS success.
METHOD CfgDiagCurrentDe : BOOL
VAR_INPUT
	/// Deviation threshold in mA, up to 500; zero disables monitoring.
	iDe_mA_u16 : UINT;
END_VAR
VAR
	cfgDiagCurrentDe_s : bds_outPwm_cfgDiagCurrentDe_ts;
END_VAR

(* --- Implementation --- *)
cfgDiagCurrentDe_s := bds_outPwm_cfgDiagCurrentDe(signal_e, iDe_mA_u16);
statusApi_e        := cfgDiagCurrentDe_s.statusApi_e;
CfgDiagCurrentDe   := Ok;
