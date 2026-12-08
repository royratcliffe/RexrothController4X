(* --- Interface --- *)
/// Sets the selected output to the supplied digital state through BDS.
VAR
END_VAR

(* --- Implementation --- *)
set_s := bds_outDig_set(signal_e, FlgEna);
