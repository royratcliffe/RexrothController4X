(* --- Interface --- *)
/// Invokes timestamp providers until one returns TRUE. Flags do not apply.
FUNCTION sys_trampolineOverwriteOpHrs
VAR_INPUT
	opHrs_pu32 : POINTER TO UDINT;
END_VAR
VAR
	opaque : USINT := 0;
	itfHas : __SYSTEM.IQueryInterface;
	itf    : I_OverwriteOpHrs;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		IF itf.OverwriteOpHrsCbk(opHrs_pu32) THEN
			EXIT;
		END_IF
	END_IF
END_WHILE
