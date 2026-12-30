(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineVinWrite : USINT
VAR_INPUT
	data_pau8     : POINTER TO USINT;
	errorCode_pu8 : POINTER TO USINT;
END_VAR
VAR
	opaque    : USINT := 0;
	itfHas    : __SYSTEM.IQueryInterface;
	itf       : I_UdsVin;
	result_u8 : USINT;
END_VAR

(* --- Implementation --- *)
uds_trampolineVinWrite := 1;

WHILE callbackFanoutHasNext(opaque, itf => itfHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		IF itf.UdsVinWriteCallback(data_pau8, errorCode_pu8, result_u8 => result_u8) THEN
			uds_trampolineVinWrite := result_u8;
			RETURN;
		END_IF
	END_IF
END_WHILE

bds_uds_setCallbackStatus(1);
