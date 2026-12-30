FUNCTION bds_sys_getTime : ULINT

(* --- Implementation --- *)
bds_sys_getTime := CounterInputs.microseconds;
