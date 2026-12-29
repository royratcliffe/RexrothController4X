(* --- Interface --- *)
/// Registers the DID read trampoline once during initialisation from a
/// trusted partition. Use the vendor length-aware API for dynamic-length DIDs.
/// Returns 0 on success or 1 if BDS rejects the callback pointer.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerDidReadTrampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerDidReadTrampoline := bds_uds_registerDidReadCallback(ADR(uds_trampolineDidRead));
