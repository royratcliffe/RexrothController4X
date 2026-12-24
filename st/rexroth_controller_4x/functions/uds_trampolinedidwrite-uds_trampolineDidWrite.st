(* --- Interface --- *)
/// Ignore the return value.
/// Use bds_uds_setCallbackStatus to indicate positive (0) response,
/// negative (1) response, or pending (16#10) request.
FUNCTION uds_trampolineDidWrite
VAR_INPUT
	/// Pointer to the data to write.
	data_pu8 : POINTER TO BYTE;
END_VAR
VAR
	activeDid_u16 : UINT;
END_VAR

(* --- Implementation --- *)
(* Ignore if no active DID. *)
IF 0 = bds_uds_GetActiveDid(ADR(activeDid_u16)) THEN
	uds_fanOutDidWrite(activeDid_u16, data_pu8);
END_IF
