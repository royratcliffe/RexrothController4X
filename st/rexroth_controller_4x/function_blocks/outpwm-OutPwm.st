(* --- Interface --- *)
/// Base block for PWM outputs with duty-cycle or closed-loop current control.
/// Bind the signal before calling configuration or setpoint methods.
FUNCTION_BLOCK ABSTRACT OutPwm EXTENDS OutCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// Setpoint current value [mA]
	iSet_mA_u16 : UINT;
	/// Measured current of the selected digital output pin [mA]
	iAct_mA_u16 : UINT;
	/// Current duty cycle [permil]
	ratDutyCycle_permil_u16 : UINT;
	/// CLC current mode, dither and deviation configuration
	statusCfg_b : bds_outPwm_statusCfg_tb;
END_VAR
