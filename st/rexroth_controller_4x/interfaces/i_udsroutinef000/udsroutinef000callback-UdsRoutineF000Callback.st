(* --- Interface --- *)
/// Handles UDS RoutineControl requests for routine identifier 16#F000.
///
/// Register the object with registerCallback and enable the BDS trampoline
/// with uds_registerRoutineF000Trampoline. Use subService_u8 to distinguish
/// start (16#01), stop (16#02), and request results (16#03).
///
/// Set the response status with bds_uds_setCallbackStatus: 0 for a positive
/// response, 1 for a negative response, or 16#10 to indicate request pending.
/// For request pending, BDS calls the callback again with the same parameters.
///
/// Return TRUE to claim the invocation, even if it is rejected or pending.
/// Return FALSE without changing the routine state, output data, error code
/// or response status to let another handler try. Do not retain BDS pointers
/// between invocations, including when a request is pending.
///
/// See the BODAS RC18-12/27-18/40 library API documentation for
/// bds_uds_registerRoutineF000Callback and bds_uds_setCallbackStatus.
METHOD UdsRoutineF000Callback : BOOL
VAR_INPUT
	/// First input data byte for the routine.
	dataIn1_u8 : BYTE;
	/// Status supplied by BDS for this invocation, not the response status.
	status_u8 : BYTE;
	/// Pointer to the routine's output data.
	dataOut1_pu8 : POINTER TO BYTE;
	/// BDS error-code byte; write it when required for a rejected request.
	errorCode_pu8 : POINTER TO BYTE;
	/// RoutineControl subfunction code, not the registration mask.
	subService_u8 : BYTE;
END_VAR
