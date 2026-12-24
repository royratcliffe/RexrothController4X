(* --- Interface --- *)
{attribute 'analysis' := '-19'}
FUNCTION uds_registerDidWriteTrampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerDidWriteTrampoline := bds_uds_registerDidWriteCallback(ADR(uds_trampolineDidWrite));
