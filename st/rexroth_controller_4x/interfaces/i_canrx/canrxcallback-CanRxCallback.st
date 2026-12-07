(* --- Interface --- *)
/// Receives a CAN frame reported by the BDS CAN receive callback.
///
/// Implement this method on an object registered with
/// registerCanRxCallback. It is called for frames received on the registered
/// channel.
METHOD CanRxCallback
VAR_INPUT
	/// BDS CAN channel that received the frame.
	chnl_e      : bds_can_Chnl_te;
	/// Frame format value supplied by BDS.
	format_u8   : USINT;
	/// CAN identifier supplied by BDS.
	id_u32      : UDINT;
	/// Number of data bytes in the frame.
	numBytes_u8 : USINT;
	/// Pointer to the frame data bytes.
	data_pau8   : POINTER TO USINT;
END_VAR
