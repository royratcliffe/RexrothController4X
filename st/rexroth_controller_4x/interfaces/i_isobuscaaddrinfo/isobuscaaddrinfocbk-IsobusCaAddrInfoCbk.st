(* --- Interface --- *)
/// Reports an address claim or address-table update for this ISOBUS instance.
METHOD IsobusCaAddrInfoCbk
VAR_INPUT
	instanceNum_u8  : USINT;
	eventType_e     : bds_isobus_caAddrCbEventType_te;
	newClaimAddr_u8 : USINT;
	/// Eight-byte controller application NAME. Read only during this callback.
	caName_pu8 : POINTER TO USINT;
END_VAR
