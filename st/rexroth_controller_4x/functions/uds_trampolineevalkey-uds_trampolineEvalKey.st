(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineEvalKey
VAR_INPUT
	diagInst_pu8 : POINTER TO BYTE;
	secLevel_u8  : USINT;
	key_pau8     : POINTER TO USINT;
	keyLen_u8    : USINT;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_UdsSecurityAccess;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		IF itf.UdsEvalKeyCallback(diagInst_pu8, secLevel_u8, key_pau8, keyLen_u8) THEN
			RETURN;
		END_IF
	END_IF
END_WHILE
