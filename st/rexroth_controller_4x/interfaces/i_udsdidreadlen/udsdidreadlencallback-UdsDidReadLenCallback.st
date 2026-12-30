(* --- Interface --- *)
/// Supplies the response byte count for a dynamic-length DID read.
///
/// Check the full active DID; the registration flags are only a prefilter.
/// This method supplies a length, not payload data. Keep the byte count
/// consistent with what the read handler will write for the same DID.
///
/// On TRUE, the trampoline writes dataLen_u16 to BDS's length pointer and
/// returns the same value to BDS. Set the response status separately when
/// required. Return FALSE without changing the response if this is not your DID.
METHOD UdsDidReadLenCallback : BOOL
VAR_INPUT
	/// Full 16-bit identifier of the active DID.
	activeDid_u16 : UINT;
END_VAR
VAR_OUTPUT
	/// Number of response bytes; assign this before returning TRUE.
	dataLen_u16 : UINT;
END_VAR
