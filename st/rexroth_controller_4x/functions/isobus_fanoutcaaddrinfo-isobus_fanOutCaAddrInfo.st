(* --- Interface --- *)
FUNCTION isobus_fanOutCaAddrInfo
VAR_INPUT
	instanceNum_u8  : USINT;
	eventType_e     : bds_isobus_caAddrCbEventType_te;
	newClaimAddr_u8 : USINT;
	caName_pu8      : POINTER TO USINT;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_IsobusCaAddrInfo;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		itf.IsobusCaAddrInfoCbk(instanceNum_u8, eventType_e, newClaimAddr_u8, caName_pu8);
	END_IF
END_WHILE
