(* --- Interface --- *)
/// Enables or disables non-hot short-circuit detection for the selected output.
/// A disabled detector cannot detect or heal non-hot short-circuit faults.
METHOD EnaNonHotSCDetn
VAR_INPUT
	/// TRUE enables detection; FALSE disables it.
	ena_l : BOOL;
END_VAR
VAR
	di_l : BOOL := NOT ena_l;
END_VAR

(* --- Implementation --- *)
IF diagParam_s.diNonHotSCDetn_l <> di_l THEN
	outDig_e := OutDig_te.cfgDiag_E;
END_IF

diagParam_s.diNonHotSCDetn_l := di_l;
