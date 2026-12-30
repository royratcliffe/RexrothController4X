(* --- Interface --- *)
/// Handles a RoutineControl F001 invocation. subService_u8 identifies start, stop or request results.
/// Set the BDS response status when handling the request.
/// Return TRUE to stop fan-out, or FALSE without changing the response.
/// Set the output before returning TRUE.
METHOD UdsRoutineF001Callback : BOOL
VAR_INPUT
	dataIn1_u8    : BYTE;
	status_u8     : BYTE;
	dataOut1_pu8  : POINTER TO BYTE;
	errorCode_pu8 : POINTER TO BYTE;
	subService_u8 : BYTE;
END_VAR
VAR_OUTPUT
	result_u8 : BYTE;
END_VAR
