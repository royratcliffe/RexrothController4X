(* --- Interface --- *)
/// Reads the digital input state through bds_inDig_get.
/// The measurement needs no threshold configuration. Use ENO to check status.
FUNCTION_BLOCK InDig EXTENDS InCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// TRUE if the digital state of input is high (FALSE = OFF, TRUE = ON)
	stHigh_l : BOOL;
END_VAR
