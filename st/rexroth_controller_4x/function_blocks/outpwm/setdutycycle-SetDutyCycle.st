(* --- Interface --- *)
METHOD SetDutyCycle : BOOL
VAR_INPUT
	ratDutyCycle_permil_u16 : UINT;
END_VAR
VAR
	setDutyCycle_s : bds_outPwm_setDutyCycle_ts;
END_VAR

(* --- Implementation --- *)
setDutyCycle_s := bds_outPwm_setDutyCycle(signal_e, ratDutyCycle_permil_u16);
statusApi_e    := setDutyCycle_s.statusApi_e;
SetDutyCycle   := Ok;
