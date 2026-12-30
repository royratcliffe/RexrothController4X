(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineRoutineF001 : BYTE
VAR_INPUT
	dataIn1_u8    : BYTE;
	status_u8     : BYTE;
	dataOut1_pu8  : POINTER TO BYTE;
	errorCode_pu8 : POINTER TO BYTE;
	subService_u8 : BYTE;
END_VAR
VAR
	opaque    : USINT := 0;
	itfHas    : __SYSTEM.IQueryInterface;
	flagsHas  : BYTE;
	itf       : I_UdsRoutineF001;
	result_u8 : BYTE;
END_VAR

(* --- Implementation --- *)
uds_trampolineRoutineF001 := 1;

WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR (flagsHas AND SHL(1, subService_u8)) <> 0) THEN
		IF itf.UdsRoutineF001Callback(dataIn1_u8,
			                          status_u8,
			                          dataOut1_pu8,
			                          errorCode_pu8,
			                          subService_u8,
			                          result_u8 => result_u8) THEN
			uds_trampolineRoutineF001 := result_u8;
			RETURN;
		END_IF
	END_IF
END_WHILE

bds_uds_setCallbackStatus(1);
