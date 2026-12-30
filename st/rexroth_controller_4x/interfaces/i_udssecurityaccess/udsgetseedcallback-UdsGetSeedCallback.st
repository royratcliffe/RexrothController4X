(* --- Interface --- *)
/// Requests seed bytes from the configured application SecurityAccess provider.
///
/// Handle only the diagnostic instance and security level your provider serves;
/// the trampoline does not filter by level. Use the buffer only during this
/// invocation and never write more than seedLen_u8 bytes.
///
/// Return TRUE to claim the request and report the BDS response status
/// separately. Return FALSE without modifying the seed buffer or response
/// status to let another provider try.
METHOD UdsGetSeedCallback : BOOL
VAR_INPUT
	/// BDS diagnostic instance context for this request.
	diagInst_pu8 : POINTER TO BYTE;
	/// SecurityAccess level supplied by BDS, not a registration mask.
	secLevel_u8  : USINT;
	/// Writable BDS seed response buffer.
	seed_pau8    : POINTER TO USINT;
	/// Number of seed bytes requested by BDS.
	seedLen_u8   : USINT;
END_VAR
