(* --- Interface --- *)
/// Enables or disables full diagnostics for the selected output.
/// Disabling test pulses is supported only for high-power outputs and limits
/// fault detection and healing.
METHOD EnaFullDiag
VAR_INPUT
	/// TRUE enables full diagnostics; FALSE disables them.
	ena_l : BOOL;
END_VAR
VAR
	di_l : BOOL := NOT ena_l;
END_VAR

(* --- Implementation --- *)
cfgDiag_l := diagParam_s.diFullDiag_l <> di_l;
diagParam_s.diFullDiag_l := di_l;
