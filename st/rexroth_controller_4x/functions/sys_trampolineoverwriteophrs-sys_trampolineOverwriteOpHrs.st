(* --- Interface --- *)
/// Invokes timestamp providers until one returns TRUE. Flags do not apply.
/// BODAS 3.0.1 declares the bds_sys_regOverwriteOpHrsCbk argument as UINT,
/// not a function pointer, so this library does not register the trampoline.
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
