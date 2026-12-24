(* --- Interface --- *)
{attribute 'analysis' := '-140'}
/// Sets the UUID for ODX identification through UDS data identifier 16#F19E.
///
/// UdsUUID calls bds_uds_setUUID once during application setup. The block
/// passes 18 bytes and does not retry, even if the API reports an error.
/// Use Load to supply the application's identifier before the first execution.
///
/// The call must run from a trusted partition. bds_uds_setUUID does not support
/// untrusted partitions or FFI access.
///
/// result_u8 reports 16#00 after success and 16#01 if the API receives an
/// invalid pointer. The code example shows one setup call and checks the result.
///
/// Code example:
///
///     PROGRAM appl_startup
///     VAR
///         udsUUID_fb : UdsUUID;
///     END_VAR
///
///     // Load the assigned identifier before this call.
///     udsUUID_fb();
///
///     IF udsUUID_fb.result_u8 = 16#00 THEN
///         (* The UUID configuration succeeded. *)
///     END_IF
FUNCTION_BLOCK UdsUUID
VAR_INPUT
END_VAR
VAR_OUTPUT
	/// After the first execution, 16#00 means success and 16#01 means an invalid pointer.
	result_u8 : USINT;
END_VAR
VAR
	/// Prevents UdsUUID from calling bds_uds_setUUID more than once.
	set_l    : BOOL                  := FALSE;
	/// 18-byte UUID for UDS data identifier 16#F19E.
	data_au8 : ARRAY[0..17] OF USINT := [16#01,
		                                 16#23,
		                                 16#45,
		                                 16#67,
		                                 16#89,
		                                 16#AB,
		                                 16#CD,
		                                 16#EF,
		                                 16#01,
		                                 16#23,
		                                 16#45,
		                                 16#67,
		                                 16#89,
		                                 16#AB,
		                                 16#CD,
		                                 16#EF,
		                                 16#00,
		                                 16#01];
END_VAR

(* --- Implementation --- *)
IF NOT set_l THEN
	result_u8 := bds_uds_setUUID(ADR(data_au8[LOWER_BOUND(data_au8, 1)]), 18);
	set_l     := TRUE;
END_IF
