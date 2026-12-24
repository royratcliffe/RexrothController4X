(* --- Interface --- *)
/// Loads one byte into the UUID data array before UdsUUID applies the value.
///
/// Load validates off_u8 against the 18-byte data array. It succeeds only
/// when UdsUUID has not yet called bds_uds_setUUID and the offset identifies
/// array element zero through element 17.
///
/// The method returns TRUE after it writes val_u8 and FALSE when set_l is already
/// TRUE or the offset is outside the array.
///
/// Example:
///
///     IF udsUUID_fb.Load(0, 16#AA) THEN
///         (* The UUID byte at offset zero now contains 16#AA. *)
///     END_IF
METHOD Load : BOOL
VAR_INPUT
	/// Zero-based offset into the 18-byte UUID data array.
	off_u8 : USINT;
	/// Byte value to store at off_u8.
	val_u8 : USINT;
END_VAR
VAR
	idx_s32 : DINT := LOWER_BOUND(data_au8, 1) + off_u8;
END_VAR

(* --- Implementation --- *)
IF NOT set_l AND LOWER_BOUND(data_au8, 1) <= idx_s32 AND idx_s32 <= UPPER_BOUND(data_au8, 1) THEN
	data_au8[idx_s32] := val_u8;
	Load              := TRUE;
END_IF
