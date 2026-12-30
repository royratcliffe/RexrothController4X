(* --- Interface --- *)
/// Passes received key bytes to the configured application SecurityAccess provider.
///
/// Handle only the diagnostic instance and security level your provider serves;
/// the trampoline does not filter by level. Treat the key buffer as read-only
/// and use at most keyLen_u8 bytes during this invocation.
///
/// Return TRUE to claim the request, not to signal that the key was accepted.
/// Report the validation result separately through the BDS response status.
/// Return FALSE without changing the response status to let another provider try.
METHOD UdsEvalKeyCallback : BOOL
VAR_INPUT
	/// BDS diagnostic instance context for this request.
	diagInst_pu8 : POINTER TO BYTE;
	/// SecurityAccess level supplied by BDS, not a registration mask.
	secLevel_u8  : USINT;
	/// Read-only BDS request buffer containing the received key.
	key_pau8     : POINTER TO USINT;
	/// Number of key bytes available in the request buffer.
	keyLen_u8    : USINT;
END_VAR
