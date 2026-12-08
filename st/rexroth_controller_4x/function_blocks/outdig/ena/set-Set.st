(* --- Interface --- *)
/// Sets the output state requested for the next function-block execution.
VAR
END_VAR

(* --- Implementation --- *)
IF ena_l <> Ena AND OutDig_te.get_E = outDig_e THEN
	outDig_e := OutDig_te.set_E;
END_IF

ena_l := Ena;
