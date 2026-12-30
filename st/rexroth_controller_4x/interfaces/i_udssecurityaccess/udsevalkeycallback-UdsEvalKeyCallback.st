(* --- Interface --- *)
/// Delegates key validation to the application's configured SecurityAccess provider.
/// Set the BDS response status when handling the request.
/// Return TRUE to stop fan-out, or FALSE without changing the response.
METHOD UdsEvalKeyCallback : BOOL
VAR_INPUT
	diagInst_pu8 : POINTER TO BYTE;
	secLevel_u8  : USINT;
	key_pau8     : POINTER TO USINT;
	keyLen_u8    : USINT;
END_VAR
