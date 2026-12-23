(* --- Interface --- *)
FUNCTION uds_fanOutRoutineF000
VAR_INPUT
	/// First input data byte for the routine.
	dataIn1_u8 : BYTE;
	/// Status value supplied by the BDS UDS module.
	status_u8 : BYTE;
	/// Pointer to the routine's output data.
	dataOut1_pu8 : POINTER TO BYTE;
	/// Pointer to the routine's error-code byte.
	errorCode_pu8 : POINTER TO BYTE;
	/// Routine Control sub-function: 1 = start, 2 = stop, 3 = request results.
	subService_u8 : BYTE;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_UdsRoutineF000;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, subService_u8)) <> 0)) THEN
		IF itf.UdsRoutineF000Callback(dataIn1_u8, status_u8, dataOut1_pu8, errorCode_pu8, subService_u8) THEN
			EXIT;
		END_IF
	END_IF
END_WHILE
