(* --- Interface --- *)
{attribute 'analysis' := '-19'}
FUNCTION uds_registerDidReadTrampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerDidReadTrampoline := bds_uds_registerDidReadCallback(ADR(uds_trampolineDidRead));
