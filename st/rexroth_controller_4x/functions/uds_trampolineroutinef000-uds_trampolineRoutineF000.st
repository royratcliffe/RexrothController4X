(* --- Interface --- *)
FUNCTION uds_trampolineRoutineF000
VAR_INPUT
	/// First input data byte for the routine.
	dataIn1_u8 : BYTE;
	/// Status value supplied by the BDS UDS module.
	status_u8 : BYTE;
	/// Pointer to the routine's output data.
	dataOut1_pu8 : POINTER TO BYTE;
	/// Pointer to the routine's error-code byte.
	errorCode_pu8 : POINTER TO BYTE;
	/// Routine Control sub-function: 1=start, 2=stop, 3=request results.
	subService_u8 : BYTE;
END_VAR

(* --- Implementation --- *)
uds_fanOutRoutineF000(dataIn1_u8, status_u8, dataOut1_pu8, errorCode_pu8, subService_u8);
