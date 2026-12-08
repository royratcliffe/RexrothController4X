(* --- Interface --- *)
/// Sets the output state requested for the next function-block execution.
VAR
END_VAR

(* --- Implementation --- *)
(* Jump directly to setting the output at the next scan cycle. But only
   if the enable state has changed and "getting" is the current state.
   This is an optimisation to shorten the reaction time when the enable
   state changes. *)
IF ena_l <> Ena AND OutDig_te.get_E = outDig_e THEN
	outDig_e := OutDig_te.set_E;
END_IF

ena_l := Ena;
