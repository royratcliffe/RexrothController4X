(* --- Interface --- *)
FUNCTION isobus_fanOutErrClr
VAR_INPUT
	instanceNum_u8 : USINT;
	dm11_l         : BOOL;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_IsobusErrClr;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		IF dm11_l THEN
			itf.IsobusDm11Cbk(instanceNum_u8);
		ELSE
			itf.IsobusDm3Cbk(instanceNum_u8);
		END_IF
	END_IF
END_WHILE
