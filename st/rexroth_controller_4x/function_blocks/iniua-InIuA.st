(* --- Interface --- *)
FUNCTION_BLOCK InIuA EXTENDS InCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// Measured current in micro Amperes
	i_uA_u16 : UINT;
	/// Shunt state of the input's current measurement
	stShunt_e : bds_inI_stShunt_te;
END_VAR
