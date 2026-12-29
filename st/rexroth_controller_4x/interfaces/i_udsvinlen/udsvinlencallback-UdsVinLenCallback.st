(* --- Interface --- *)
/// Supplies the VIN length before BDS reads DID 16#F190.
/// Set the BDS response status when handling the request.
/// Return TRUE to stop fan-out, or FALSE without changing the response.
/// Set the output before returning TRUE.
METHOD UdsVinLenCallback : BOOL
VAR_INPUT
	dataLen_pu16 : POINTER TO UINT;
END_VAR
VAR_OUTPUT
	result_u16 : UINT;
END_VAR
