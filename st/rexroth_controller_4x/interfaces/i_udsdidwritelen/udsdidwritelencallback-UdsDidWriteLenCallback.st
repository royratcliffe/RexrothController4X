(* --- Interface --- *)
/// Consumes a DID write request with an explicit byte count.
///
/// Check the full active DID and validate the supplied length against the
/// DID's application rules before reading the buffer or applying the write.
/// Never read beyond dataLen_u16 bytes.
///
/// Return FALSE without applying the write or changing the response if this
/// is not your DID. On TRUE, the trampoline returns result_u16 to BDS.
/// Set any required error code or response status separately; TRUE only
/// stops fan-out and does not mean the write succeeded.
METHOD UdsDidWriteLenCallback : BOOL
VAR_INPUT
	/// Full 16-bit identifier of the active DID.
	activeDid_u16 : UINT;
	/// Read-only BDS request buffer, valid for this invocation only.
	data_pau8     : POINTER TO USINT;
	/// Number of bytes in the request buffer.
	dataLen_u16   : UINT;
	/// BDS error-code byte; write it when required for a rejected request.
	errorCode_pu8 : POINTER TO USINT;
END_VAR
VAR_OUTPUT
	/// Native BDS write callback return value; assign before returning TRUE.
	result_u16 : UINT;
END_VAR
