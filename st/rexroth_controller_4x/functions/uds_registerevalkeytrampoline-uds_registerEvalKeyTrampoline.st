(* --- Interface --- *)
/// Registers the library UDS EvalKey trampoline.
/// Call once during initialisation in a trusted partition.
/// Returns the BDS registration status unchanged.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerEvalKeyTrampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerEvalKeyTrampoline := bds_uds_registerEvalKeyCallback(ADR(uds_trampolineEvalKey));
