(* --- Interface --- *)
/// Controls a BODAS digital output and its diagnostic configuration.
{attribute 'analysis' := '-62'}
FUNCTION_BLOCK OutDig EXTENDS OutCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// Digital status of the selected digital output pin (FALSE = Low/Off, TRUE = High/On)
	stFlgEna_l : BOOL;
	/// Measured current of the selected digital output pin [mA]
	iAct_mA_u16 : UINT;
END_VAR
