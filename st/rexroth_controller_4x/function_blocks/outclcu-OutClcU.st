(* --- Interface --- *)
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
