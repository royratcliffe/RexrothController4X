(* --- Interface --- *)
METHOD PROTECTED Get
VAR
	get_s : bds_outPwm_get_ts;
END_VAR

(* --- Implementation --- *)
get_s                   := bds_outPwm_get(signal_e);
iSet_mA_u16             := get_s.iSet_u16;
iAct_mA_u16             := get_s.iAct_mA_u16;
ratDutyCycle_permil_u16 := get_s.ratDutyCycle_permil_u16;
statusDiag_b            := get_s.statusDiag_b;
statusCfg_b             := get_s.statusCfg_b;
statusApi_e             := get_s.statusApi_e;
