(* --- Interface --- *)
FUNCTION callbackFanoutHasNext : BOOL
VAR_IN_OUT
	opaque : USINT;
END_VAR
VAR_OUTPUT
	itf   : __SYSTEM.IQueryInterface;
	flags : BYTE;
END_VAR

(* --- Implementation --- *)
callbackFanoutHasNext := g_callbackFanout.HasNext(opaque, itf => itf, flags => flags);
