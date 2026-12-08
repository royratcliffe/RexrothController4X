(* --- Interface --- *)
/// Reads the output state and diagnostic information from BDS.
VAR
END_VAR

(* --- Implementation --- *)
get_s  := bds_outDig_get(signal_e);
FlgEna := get_s.stFlgEna_l;
