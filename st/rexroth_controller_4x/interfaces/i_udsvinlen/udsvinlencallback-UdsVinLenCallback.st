(* --- Interface --- *)
/// Supplies the configured VIN length before BDS reads DID 16#F190.
///
/// Report the same byte count that UdsVinReadCallback will write, up to 17.
/// Unlike UdsDidReadLenCallback, this method receives BDS's length pointer
/// directly. The trampoline does not copy result_u16 into that pointer.
///
/// On TRUE, the trampoline returns result_u16 to BDS. Set any required BDS
/// response status separately. Return FALSE without writing through the
/// pointer or changing the response status to let another provider try.
METHOD UdsVinLenCallback : BOOL
VAR_INPUT
	/// BDS length output in bytes, valid for this invocation only.
	dataLen_pu16 : POINTER TO UINT;
END_VAR
VAR_OUTPUT
	/// Native BDS callback return value; assign before returning TRUE.
	result_u16 : UINT;
END_VAR
