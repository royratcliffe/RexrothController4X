(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineVinLen : UINT
VAR_INPUT
	dataLen_pu16 : POINTER TO UINT;
END_VAR
VAR
	opaque     : USINT := 0;
	itfHas     : __SYSTEM.IQueryInterface;
	itf        : I_UdsVinLen;
	result_u16 : UINT;
END_VAR

(* --- Implementation --- *)
uds_trampolineVinLen := 0;

WHILE callbackFanoutHasNext(opaque, itf => itfHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		IF itf.UdsVinLenCallback(dataLen_pu16, result_u16 => result_u16) THEN
			uds_trampolineVinLen := result_u16;
			RETURN;
		END_IF
	END_IF
END_WHILE

bds_uds_setCallbackStatus(1);
