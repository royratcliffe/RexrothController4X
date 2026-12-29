(* --- Interface --- *)
/// Registers the library UDS GetSeed trampoline.
/// Call once during initialisation in a trusted partition.
/// Returns the BDS registration status unchanged.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerGetSeedTrampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerGetSeedTrampoline := bds_uds_registerGetSeedCallback(ADR(uds_trampolineGetSeed));
