(* --- Interface --- *)
METHOD FanoutUdsRoutineF000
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
	subservice_u8    : BYTE;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_BdsUdsRoutineF000Callback;
END_VAR

(* --- Implementation --- *)
WHILE registeredInterfaces.HasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, subservice_u8)) <> 0)) THEN
		IF itf.UdsRoutineF000Callback(dataIn1, status, dataOut1, Error_Code, subservice_u8) THEN
			EXIT;
		END_IF
	END_IF
END_WHILE
