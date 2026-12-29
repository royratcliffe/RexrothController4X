(* --- Interface --- *)
/// Registers the library UDS RoutineF001 trampoline.
/// Call once during initialisation in a trusted partition.
/// Returns the BDS registration status unchanged.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerRoutineF001Trampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerRoutineF001Trampoline := bds_uds_registerRoutineF001Callback(ADR(uds_trampolineRoutineF001));
