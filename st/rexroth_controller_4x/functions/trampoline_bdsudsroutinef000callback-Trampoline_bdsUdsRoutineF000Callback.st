(* --- Interface --- *)
FUNCTION Trampoline_bdsUdsRoutineF000Callback
VAR_INPUT
	/// First input data byte for the routine.
	dataIn1 : BYTE;
	/// Status value supplied by the BDS UDS module.
	status : BYTE;
	/// Pointer to the routine's output data.
	dataOut1 : POINTER TO BYTE;
	/// Pointer to the routine's error-code byte.
	Error_Code : POINTER TO BYTE;
	/// RoutineControl subfunction: 1=start, 2=stop, 3=request results.
	subservice_u8 : BYTE;
END_VAR

(* --- Implementation --- *)
g_CallbackFanout_fb.FanoutUdsRoutineF000(dataIn1, status, dataOut1, Error_Code, subservice_u8);
