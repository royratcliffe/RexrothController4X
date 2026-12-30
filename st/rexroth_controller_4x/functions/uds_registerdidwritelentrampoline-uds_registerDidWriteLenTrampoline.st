(* --- Interface --- *)
/// Registers the library UDS DidWriteLen trampoline.
/// Call once during initialisation in a trusted partition.
/// Returns the BDS registration status unchanged.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerDidWriteLenTrampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerDidWriteLenTrampoline := bds_uds_registerDidWriteLenCallback(ADR(uds_trampolineDidWriteLen));
