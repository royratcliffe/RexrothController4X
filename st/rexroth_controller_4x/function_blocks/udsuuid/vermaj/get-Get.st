(* --- Interface --- *)
VAR
END_VAR

(* --- Implementation --- *)
(* Return the configured major-version byte. *)
VerMaj := data_au8[LOWER_BOUND(data_au8, 1) + 16];
