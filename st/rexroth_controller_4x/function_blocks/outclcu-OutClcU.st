(* --- Interface --- *)
/// Controls a BODAS analogue voltage output in closed loop.
/// BDS uses the voltage read-back as an analogue input at a zero setpoint;
/// it does not provide the same diagnostics as a standard input.
FUNCTION_BLOCK OutClcU EXTENDS OutCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// Actual voltage measurement value [mV]
	uAct_mV_u16 : UINT;
	/// Current setpoint voltage [mV]
	uSet_mV_u16 : UINT;
END_VAR
