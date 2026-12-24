(* --- Interface --- *)
/// Handles UDS RoutineControl requests for routine identifier F000.
///
/// Register the object with registerCallback and enable the BDS trampoline
/// with uds_registerRoutineF000Trampoline. BDS uses the same trampoline for
/// startRoutine, stopRoutine and requestRoutineResults.
///
/// Set the response status with bds_uds_setCallbackStatus: 0 for a positive
/// response, 1 for a negative response, or 16#0010 to indicate request pending.
/// For request pending, BDS calls the callback again with the same parameters.
///
/// Return TRUE when the callback processed the invocation successfully, or
/// FALSE to let other objects handle it. TRUE stops fan-out. Use
/// bds_uds_setCallbackStatus separately to report the UDS response.
///
/// See the BODAS RC18-12/27-18/40 library API documentation for
/// bds_uds_registerRoutineF000Callback and bds_uds_setCallbackStatus.
METHOD UdsRoutineF000Callback : BOOL
VAR_INPUT
	/// First input data byte for the routine.
	dataIn1_u8 : BYTE;
	/// Status value supplied by the BDS UDS module.
	status_u8 : BYTE;
	/// Pointer to the routine's output data.
	dataOut1_pu8 : POINTER TO BYTE;
	/// Pointer to the routine's error-code byte.
	errorCode_pu8 : POINTER TO BYTE;
	/// Routine Control sub-function.
	subService_u8 : BYTE;
END_VAR
