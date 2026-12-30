(* --- Interface --- *)
/// Registers the library UDS VinLen trampoline.
/// Call once during initialisation in a trusted partition.
/// Returns the BDS registration status unchanged.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerVinLenTrampoline : bds_udsCmn_statusApi_te
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerVinLenTrampoline := bds_uds_registerVinLenCallback(ADR(uds_trampolineVinLen));
