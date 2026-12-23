(* --- Interface --- *)
METHOD PROTECTED CfgDiag : bds_outCmn_statusApi_te
VAR_INPUT
	diagParam_s : bds_outCmn_diagParam_ts;
END_VAR
VAR
	cfgDiag_s : bds_outPwm_cfgDiag_ts;
END_VAR

(* --- Implementation --- *)
cfgDiag_s := bds_outPwm_cfgDiag(signal_e, diagParam_s);
CfgDiag   := cfgDiag_s.statusApi_e;
