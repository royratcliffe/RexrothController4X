(* --- Interface --- *)
/// Reads input resistance through bds_inR_get without configuring a range.
/// BDS measures 20 to 400000 ohms and reports 700000 ohms for an open load
/// or a short to battery. Use ENO to check the measurement status.
FUNCTION_BLOCK InR EXTENDS InCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// Resistance of the input in Ohms
	r_ohm_u32 : UDINT;
END_VAR
