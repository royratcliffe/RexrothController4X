(* --- Interface --- *)
/// Handles a DID write. Check the full DID before reading the request buffer
/// using the configured data size; this callback receives no length argument.
/// Return TRUE to stop fan-out or FALSE to let another object handle the DID.
/// For a handled request, use bds_uds_setCallbackStatus separately: 0 for
/// positive, 1 for negative, or 16#10 for pending.
METHOD UdsDidWriteCallback : BOOL
VAR_INPUT
	/// Active DID.
	activeDid_u16 : UINT;
	/// Pointer to the BDS request buffer.
	data_pu8 : POINTER TO BYTE;
END_VAR
