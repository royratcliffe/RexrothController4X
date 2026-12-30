(* --- Interface --- *)
FUNCTION isobus_trampolineCaAddrInfo10
VAR_INPUT
	eventType_e     : bds_isobus_caAddrCbEventType_te;
	newClaimAddr_u8 : USINT;
	caName_pu8      : POINTER TO USINT;
END_VAR

(* --- Implementation --- *)
isobus_fanOutCaAddrInfo(10, eventType_e, newClaimAddr_u8, caName_pu8);
