(* --- Interface --- *)
{attribute 'analysis' := '-140'}
/// Sets the major and minor version bytes in the UUID data array.
///
/// SetVer stores maj_u8 at array offset 16 and min_u8 at array offset 17.
/// Call SetVer before the first block execution. After the first registration
/// attempt, Load rejects both writes and SetVer reports no status.
///
/// Example:
///
///     udsUUID_fb.SetVer(maj_u8 := 16#01, min_u8 := 16#02);
METHOD SetVer
VAR_INPUT
	/// UUID major-version byte at array offset 16.
	maj_u8 : USINT;
	/// UUID minor-version byte at array offset 17.
	min_u8 : USINT;
END_VAR
VAR
	load_l : BOOL;
END_VAR

(* --- Implementation --- *)
load_l := Load(16, maj_u8) AND Load(17, min_u8);
