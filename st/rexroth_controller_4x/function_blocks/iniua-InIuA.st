(* --- Interface --- *)
/// Reads analogue input current in microamps through bds_inI_get.
/// The BDS measurement range is 0 to 24 mA and requires an active shunt.
/// Configure the shunt in easyConfig or control it with bds_inI_ctrlShunt.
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
