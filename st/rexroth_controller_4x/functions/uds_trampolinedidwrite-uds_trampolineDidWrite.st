(* --- Interface --- *)
/// Dispatches a DID write only when BDS reports a valid active DID.
FUNCTION uds_trampolineDidWrite
VAR_INPUT
	/// BDS request buffer that the write handler consumes.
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
