(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineDidReadLen : UINT
VAR_INPUT
	dataLen_pu16 : POINTER TO UINT;
END_VAR
VAR
	activeDid_u16 : UINT;
	didFlags_u8   : BYTE;
	opaque        : USINT := 0;
	itfHas        : __SYSTEM.IQueryInterface;
	flagsHas      : BYTE;
	itf           : I_UdsDidReadLen;
	dataLen_u16   : UINT;
END_VAR

(* --- Implementation --- *)
uds_trampolineDidReadLen := 0;

IF bds_uds_GetActiveDid(ADR(activeDid_u16)) <> 0 THEN
	bds_uds_setCallbackStatus(1);
	RETURN;
END_IF

didFlags_u8 := TO_BYTE(SHR(activeDid_u16, 8)) XOR TO_BYTE(activeDid_u16);

IF dataLen_pu16 = 0 THEN
	bds_uds_setCallbackStatus(1);
	RETURN;
END_IF

WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR (flagsHas AND didFlags_u8) <> 0) THEN
		IF itf.UdsDidReadLenCallback(activeDid_u16, dataLen_u16 => dataLen_u16) THEN
			dataLen_pu16^            := dataLen_u16;
			uds_trampolineDidReadLen := dataLen_u16;
			RETURN;
		END_IF
	END_IF
END_WHILE

bds_uds_setCallbackStatus(1);
