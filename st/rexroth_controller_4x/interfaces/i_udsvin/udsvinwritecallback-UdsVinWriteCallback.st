(* --- Interface --- *)
/// Consumes the VIN bytes for a write to DID 16#F190.
///
/// BDS does not pass a buffer length. Read only the configured VIN length
/// (at most 17 bytes) and validate the value before applying the write.
///
/// On TRUE, the trampoline returns result_u8 to BDS, including when the
/// provider rejects the write. Set any required error code or response
/// status separately. Return FALSE without applying the write or changing
/// the response so another provider can try.
METHOD UdsVinWriteCallback : BOOL
VAR_INPUT
	/// Read-only BDS request buffer, valid for this invocation only.
	data_pau8     : POINTER TO USINT;
	/// BDS error-code byte; write it when required for a rejected request.
	errorCode_pu8 : POINTER TO USINT;
END_VAR
VAR_OUTPUT
	/// Native BDS callback return value; assign before returning TRUE.
	result_u8 : USINT;
END_VAR
