(* --- Interface --- *)
/// Enables or disables open-load detection for the selected output.
/// A disabled detector cannot detect or heal open-load faults.
METHOD EnaOpenLoadDetn
VAR_INPUT
	/// TRUE enables open-load detection; FALSE disables it.
	ena_l : BOOL;
END_VAR
VAR
	di_l : BOOL := NOT ena_l;
END_VAR

(* --- Implementation --- *)
cfgDiag_l := diagParam_s.diOpenLoadDetn_l <> di_l;
diagParam_s.diOpenLoadDetn_l := di_l;
