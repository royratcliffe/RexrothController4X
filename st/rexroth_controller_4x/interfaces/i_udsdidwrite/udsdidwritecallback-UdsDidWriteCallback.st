(* --- Interface --- *)
/// Consumes the request data for a fixed-length DID write.
///
/// Check the full active DID before reading. The registration flags only
/// prefilter requests; they do not uniquely identify a DID. There is no
/// length argument, so read only the byte count configured for the DID.
///
/// Return TRUE if this handler owns the request, even when it rejects the
/// write or reports it as pending. Report the result separately with
/// bds_uds_setCallbackStatus: 0 for positive, 1 for negative, 16#10 for pending.
/// Return FALSE without applying the write or changing the response status
/// if this is not your DID.
METHOD UdsDidWriteCallback : BOOL
VAR_INPUT
	/// Full 16-bit identifier of the active DID.
	activeDid_u16 : UINT;
	/// Read-only BDS request buffer, valid for this invocation only.
	data_pu8 : POINTER TO BYTE;
END_VAR
