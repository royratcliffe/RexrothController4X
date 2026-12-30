(* --- Interface --- *)
/// Dispatches the BDS callback and rejects the request if no provider handles it.
FUNCTION uds_trampolineGetSeed
VAR_INPUT
	diagInst_pu8 : POINTER TO BYTE;
	secLevel_u8  : USINT;
	seed_pau8    : POINTER TO USINT;
	seedLen_u8   : USINT;
END_VAR
VAR
	opaque : USINT := 0;
	itfHas : __SYSTEM.IQueryInterface;
	itf    : I_UdsSecurityAccess;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		IF itf.UdsGetSeedCallback(diagInst_pu8, secLevel_u8, seed_pau8, seedLen_u8) THEN
			RETURN;
		END_IF
	END_IF
END_WHILE

bds_uds_setCallbackStatus(1);
