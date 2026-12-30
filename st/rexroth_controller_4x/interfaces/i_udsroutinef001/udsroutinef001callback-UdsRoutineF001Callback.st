(* --- Interface --- *)
/// Handles UDS RoutineControl requests for routine identifier 16#F001.
///
/// Register with registerCallback and enable uds_registerRoutineF001Trampoline.
/// Use subService_u8 to distinguish start (16#01), stop (16#02), and request
/// results (16#03). The data and error-code pointers are valid only during
/// the current invocation.
///
/// On TRUE, the trampoline returns result_u8 to BDS. Set the diagnostic
/// response separately with bds_uds_setCallbackStatus. Return FALSE without
/// changing routine state or the response to let another handler try.
METHOD UdsRoutineF001Callback : BOOL
VAR_INPUT
	/// First input data byte for the routine.
	dataIn1_u8    : BYTE;
	/// Status supplied by BDS for this invocation, not the response status.
	status_u8     : BYTE;
	/// Pointer to the routine's output data.
	dataOut1_pu8  : POINTER TO BYTE;
	/// BDS error-code byte; write it when required for a rejected request.
	errorCode_pu8 : POINTER TO BYTE;
	/// RoutineControl subfunction code, not the registration mask.
	subService_u8 : BYTE;
END_VAR
VAR_OUTPUT
	/// Native BDS callback return value; assign before returning TRUE.
	result_u8 : BYTE;
END_VAR
