(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineDidWriteLen : UINT
VAR_INPUT
	data_pau8     : POINTER TO USINT;
	dataLen_u16   : UINT;
	errorCode_pu8 : POINTER TO USINT;
END_VAR
VAR
	activeDid_u16 : UINT;
	didFlags_u8   : BYTE;
	opaque        : USINT := 0;
	itfHas        : __SYSTEM.IQueryInterface;
	flagsHas      : BYTE;
	itf           : I_UdsDidWriteLen;
	result_u16    : UINT;
END_VAR

(* --- Implementation --- *)
uds_trampolineDidWriteLen := 1;

IF bds_uds_GetActiveDid(ADR(activeDid_u16)) <> 0 THEN
	bds_uds_setCallbackStatus(1);
	RETURN;
END_IF

didFlags_u8 := TO_BYTE(SHR(activeDid_u16, 8)) XOR TO_BYTE(activeDid_u16);

WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR (flagsHas AND didFlags_u8) <> 0) THEN
		IF itf.UdsDidWriteLenCallback(activeDid_u16, data_pau8, dataLen_u16, errorCode_pu8, result_u16 => result_u16) THEN
			uds_trampolineDidWriteLen := result_u16;
			RETURN;
		END_IF
	END_IF
END_WHILE

bds_uds_setCallbackStatus(1);
