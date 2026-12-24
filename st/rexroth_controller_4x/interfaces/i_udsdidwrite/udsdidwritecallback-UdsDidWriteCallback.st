(* --- Interface --- *)
METHOD UdsDidWriteCallback : BOOL
VAR_INPUT
	/// Active DID.
	activeDid_u16 : UINT;
	/// Pointer to the data to write.
	data_pu8 : POINTER TO BYTE;
END_VAR
