(* --- Interface --- *)
/// Supplies the length in bytes for a dynamic-length DID read. Check the full active DID.
/// Set the BDS response status when handling the request.
/// Return TRUE to stop fan-out, or FALSE without changing the response.
/// Set the output before returning TRUE.
METHOD UdsDidReadLenCallback : BOOL
VAR_INPUT
	activeDid_u16 : UINT;
END_VAR
VAR_OUTPUT
	dataLen_u16 : UINT;
END_VAR
