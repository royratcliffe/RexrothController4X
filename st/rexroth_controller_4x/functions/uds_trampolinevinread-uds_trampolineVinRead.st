(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineVinRead : USINT
VAR_INPUT
	data_pau8 : POINTER TO USINT;
END_VAR
VAR
	opaque    : USINT := 0;
	itfHas    : __SYSTEM.IQueryInterface;
	flagsHas  : BYTE;
	itf       : I_UdsVin;
	result_u8 : USINT;
END_VAR

(* --- Implementation --- *)
uds_trampolineVinRead := 1;

WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		IF itf.UdsVinReadCallback(data_pau8, result_u8 => result_u8) THEN
			uds_trampolineVinRead := result_u8;
			RETURN;
		END_IF
	END_IF
END_WHILE
