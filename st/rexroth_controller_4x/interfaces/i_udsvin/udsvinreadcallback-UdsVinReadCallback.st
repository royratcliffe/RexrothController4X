(* --- Interface --- *)
/// Supplies the VIN bytes for DID 16#F190.
///
/// BDS does not pass a buffer length. Write only the configured VIN length
/// (at most 17 bytes), consistent with the separate UdsVinLenCallback if
/// it is registered.
///
/// On TRUE, the trampoline returns result_u8 to BDS. Set any required BDS
/// response status separately. Return FALSE with the buffer and response
/// status unchanged to let another provider try.
METHOD UdsVinReadCallback : BOOL
VAR_INPUT
	/// Writable BDS response buffer, valid for this invocation only.
	data_pau8 : POINTER TO USINT;
END_VAR
VAR_OUTPUT
	/// Native BDS read callback return value; assign before returning TRUE.
	result_u8 : USINT;
END_VAR
