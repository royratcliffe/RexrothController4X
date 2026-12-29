(* --- Interface --- *)
/// Fills the BDS response buffer for VIN DID 16#F190.
/// Set the BDS response status when handling the request.
/// Return TRUE to stop fan-out, or FALSE without changing the response.
/// Set the output before returning TRUE.
METHOD UdsVinReadCallback : BOOL
VAR_INPUT
	data_pau8 : POINTER TO USINT;
END_VAR
VAR_OUTPUT
	result_u8 : USINT;
END_VAR
