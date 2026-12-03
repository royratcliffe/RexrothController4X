(* --- Interface --- *)
FUNCTION_BLOCK CanRxLogger IMPLEMENTS I_BdsCanRxCallback
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	callbackCounters_u32 : ARRAY[1..4] OF UDINT;
END_VAR
