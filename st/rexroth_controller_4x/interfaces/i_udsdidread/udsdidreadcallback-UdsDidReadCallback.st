(* --- Interface --- *)
/// Supplies the response data for a DID read.
///
/// Check the full active DID before writing. The registration flags only
/// prefilter requests; they do not uniquely identify a DID. This method
/// receives no byte count, so write only the size configured for the DID.
///
/// Return TRUE if this handler owns the request, even for a negative or
/// pending response. Set that response with bds_uds_setCallbackStatus:
/// 0 for positive, 1 for negative, or 16#10 for pending. Return FALSE
/// without touching the buffer or response status to let another handler try.
METHOD UdsDidReadCallback : BOOL
VAR_INPUT
	/// Full 16-bit identifier of the active DID.
	activeDid_u16 : UINT;
	/// Writable BDS response buffer, valid for this invocation only.
	data_pu8 : POINTER TO BYTE;
END_VAR
