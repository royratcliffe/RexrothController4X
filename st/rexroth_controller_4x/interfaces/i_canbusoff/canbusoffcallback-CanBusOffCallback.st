(* --- Interface --- *)
/// Notifies the object of a CAN bus-off event. BDS handles recovery.
/// Register the object with registerCallback and enable the notification
/// for its channel with can_registerBusOffTrampoline.
METHOD CanBusOffCallback
VAR_INPUT
	/// BDS CAN channel that went bus-off.
	chnl_e : bds_can_Chnl_te;
	/// Status of CAN channel.
	status_u16 : UINT;
END_VAR
