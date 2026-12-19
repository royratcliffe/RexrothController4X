(* --- Interface --- *)
/// Enables or disables control and diagnostics for the selected output.
/// Disabling control also disables diagnostics; configure unused outputs
/// before the function block's next execution.
METHOD EnaCntlAndDiag
VAR_INPUT
	/// TRUE enables control and diagnostics; FALSE disables both.
	ena_l : BOOL;
END_VAR
VAR
	di_l : BOOL := NOT ena_l;
END_VAR

(* --- Implementation --- *)
diagParam_as[1].diCntlAndDiag_l := di_l;
