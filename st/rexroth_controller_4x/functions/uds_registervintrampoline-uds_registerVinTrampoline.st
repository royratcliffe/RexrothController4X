(* --- Interface --- *)
/// Registers the library UDS Vin trampoline.
/// Call once during initialisation in a trusted partition.
/// Returns the BDS registration status unchanged.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerVinTrampoline : bds_udsCmn_statusApi_te
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerVinTrampoline := bds_uds_registerVinCallback(ADR(uds_trampolineVinRead), ADR(uds_trampolineVinWrite));
