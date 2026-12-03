(* --- Interface --- *)
/// Handles UDS RoutineControl requests for routine identifier F000.
///
/// Register this callback with bds_uds_registerRoutineF000Callback. It is
/// shared by the startRoutine, stopRoutine and requestRoutineResults
/// subfunctions.
///
/// Set the response status with bds_uds_setCallbackStatus: 0 for a positive
/// response, 1 for a negative response, or 16#0010 to indicate request pending.
/// For request pending, BDS calls the callback again with the same parameters.
///
/// Return TRUE when the callback processed the invocation successfully, or
/// FALSE if callback processing failed. TRUE terminates the fan-out so that
/// no subsequent callback is invoked. This return value is separate from
/// the UDS response status, which must be set with bds_uds_setCallbackStatus.
///
/// See the BODAS RC18-12/27-18/40 library API documentation for
/// bds_uds_registerRoutineF000Callback and bds_uds_setCallbackStatus.
METHOD UdsRoutineF000Callback : BOOL
VAR_INPUT
	/// First input data byte for the routine.
	dataIn1       : BYTE;
	/// Status value supplied by the BDS UDS module.
	status        : BYTE;
	/// Pointer to the routine's output data.
	dataOut1      : POINTER TO BYTE;
	/// Pointer to the routine's error-code byte.
	Error_Code    : POINTER TO BYTE;
	/// RoutineControl subfunction: 1=start, 2=stop, 3=request results.
	subservice_u8 : BYTE;
END_VAR
