(* --- Interface --- *)
VAR
END_VAR

(* --- Implementation --- *)
(* Return the configured minor-version byte. *)
VerMin := data_au8[LOWER_BOUND(data_au8, 1) + 17];
