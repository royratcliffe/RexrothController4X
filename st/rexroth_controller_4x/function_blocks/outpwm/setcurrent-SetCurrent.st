(* --- Interface --- *)
/// Requests a current setpoint in closed-loop current mode.
/// Returns TRUE on BDS success; a fault can lock the output without clearing
/// the setpoint.
METHOD SetCurrent : BOOL
VAR_INPUT
	/// Current for a PWM output when configured as closed loop control [mA]
	i_mA_u16 : UINT;
END_VAR
VAR
	setCurrent_s : bds_outPwm_setCurrent_ts;
END_VAR

(* --- Implementation --- *)
setCurrent_s := bds_outPwm_setCurrent(signal_e, i_mA_u16);
statusApi_e  := setCurrent_s.statusApi_e;
SetCurrent   := Ok;
