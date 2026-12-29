(* --- Interface --- *)
/// Requests a PWM duty cycle and returns TRUE on BDS success.
/// A fault can lock the output without clearing the setpoint.
METHOD SetDutyCycle : BOOL
VAR_INPUT
	/// Duty cycle in parts per thousand (0 to 1000).
	ratDutyCycle_permil_u16 : UINT;
END_VAR
VAR
	setDutyCycle_s : bds_outPwm_setDutyCycle_ts;
END_VAR

(* --- Implementation --- *)
setDutyCycle_s := bds_outPwm_setDutyCycle(signal_e, ratDutyCycle_permil_u16);
statusApi_e    := setDutyCycle_s.statusApi_e;
SetDutyCycle   := Ok;
