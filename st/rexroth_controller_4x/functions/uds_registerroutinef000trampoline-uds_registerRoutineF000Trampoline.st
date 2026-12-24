(* --- Interface --- *)
{attribute 'analysis' := '-19'}
FUNCTION uds_registerRoutineF000Trampoline : USINT
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
uds_registerRoutineF000Trampoline := bds_uds_registerRoutineF000Callback(ADR(uds_trampolineRoutineF000));
