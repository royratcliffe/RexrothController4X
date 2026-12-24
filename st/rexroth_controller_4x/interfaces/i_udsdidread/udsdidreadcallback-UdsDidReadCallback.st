(* --- Interface --- *)
METHOD UdsDidReadCallback : BOOL
VAR_INPUT
	/// Active DID.
	activeDid_u16 : UINT;
	/// Pointer to the data to read.
	data_pu8 : POINTER TO BYTE;
END_VAR
