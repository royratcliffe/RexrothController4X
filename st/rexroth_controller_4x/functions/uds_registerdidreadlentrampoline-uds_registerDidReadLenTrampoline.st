(* --- Interface --- *)
/// Registers the library UDS DidReadLen trampoline.
/// Call once during initialisation in a trusted partition.
/// Returns the BDS registration status unchanged.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerDidReadLenTrampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerDidReadLenTrampoline := bds_uds_registerDidReadLenCallback(ADR(uds_trampolineDidReadLen));
