(* --- Interface --- *)
/// Dispatches a DID read only when BDS reports a valid active DID.
FUNCTION uds_trampolineDidRead
VAR_INPUT
	/// BDS response buffer that the read handler fills.
	data_pu8 : POINTER TO BYTE;
END_VAR
VAR
	activeDid_u16 : UINT;
END_VAR

(* --- Implementation --- *)
(* Ignore if no active DID. *)
IF 0 = bds_uds_GetActiveDid(ADR(activeDid_u16)) THEN
	uds_fanOutDidRead(activeDid_u16, data_pu8);
END_IF
