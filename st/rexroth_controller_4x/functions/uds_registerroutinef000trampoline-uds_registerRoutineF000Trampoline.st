(* --- Interface --- *)
/// Registers the library trampoline for UDS Routine Control identifier 16#F000.
///
/// BDS uses the same trampoline for start routine, stop routine and
/// request routine results. Call this function once during application
/// initialisation, after the BDS APIs become available, from a trusted partition.
/// Register callback objects separately with registerCallback.
///
/// Returns the BDS registration status: 0 means success; 1 means BDS
/// rejected the callback pointer.
{attribute 'analysis' := '-19'}
FUNCTION uds_registerRoutineF000Trampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerRoutineF000Trampoline := bds_uds_registerRoutineF000Callback(ADR(uds_trampolineRoutineF000));
