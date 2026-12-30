(* --- Interface --- *)
/// Handles a dynamic-length DID write. Check the full active DID and the byte count.
/// Set the BDS response status when handling the request.
/// Return TRUE to stop fan-out, or FALSE without changing the response.
/// Set the output before returning TRUE.
METHOD UdsDidWriteLenCallback : BOOL
VAR_INPUT
	activeDid_u16 : UINT;
	data_pau8     : POINTER TO USINT;
	dataLen_u16   : UINT;
	errorCode_pu8 : POINTER TO USINT;
END_VAR
VAR_OUTPUT
	result_u16 : UINT;
END_VAR
