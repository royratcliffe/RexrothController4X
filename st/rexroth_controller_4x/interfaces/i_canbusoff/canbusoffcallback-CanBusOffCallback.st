(* --- Interface --- *)
METHOD CanBusOffCallback
VAR_INPUT
	/// BDS CAN channel that went bus-off.
	chnl_e : bds_can_Chnl_te;
	/// Status of CAN channel.
	status_u16 : UINT;
END_VAR
