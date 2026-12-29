(* --- Interface --- *)
/// Supplies a replacement timestamp for UDS service 16#1904 environment data.
/// The ECU's persistent operating-hours counter is not changed.
METHOD OverwriteOpHrsCbk
VAR_INPUT
	/// Writable four-byte timestamp. Use this pointer only during the callback.
	opHrs_pu32 : POINTER TO UDINT;
END_VAR
