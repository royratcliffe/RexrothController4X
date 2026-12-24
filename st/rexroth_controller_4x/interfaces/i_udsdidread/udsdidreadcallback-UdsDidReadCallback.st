(* --- Interface --- *)
/// Handles a DID read. Check the full DID before filling the response buffer
/// with the configured data size; this callback receives no length argument.
/// Return TRUE to stop fan-out or FALSE to let another object handle the DID.
/// For a handled request, use bds_uds_setCallbackStatus separately: 0 for
/// positive, 1 for negative, or 16#10 for pending.
METHOD UdsDidReadCallback : BOOL
VAR_INPUT
	/// Active DID.
	activeDid_u16 : UINT;
	/// Pointer to the BDS response buffer.
	data_pu8 : POINTER TO BYTE;
END_VAR
