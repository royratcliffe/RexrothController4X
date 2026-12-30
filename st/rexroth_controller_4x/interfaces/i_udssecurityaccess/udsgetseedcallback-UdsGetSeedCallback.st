(* --- Interface --- *)
/// Delegates seed generation to the application's configured SecurityAccess provider.
/// Set the BDS response status when handling the request.
/// Return TRUE to stop fan-out, or FALSE without changing the response.
METHOD UdsGetSeedCallback : BOOL
VAR_INPUT
	diagInst_pu8 : POINTER TO BYTE;
	secLevel_u8  : USINT;
	seed_pau8    : POINTER TO USINT;
	seedLen_u8   : USINT;
END_VAR
