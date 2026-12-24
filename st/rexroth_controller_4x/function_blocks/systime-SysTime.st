(* --- Interface --- *)
/// Reports the controller system time since the last reset in whole milliseconds.
///
/// SysTime calls bds_sys_getTime once on each execution. The BDS function
/// reports elapsed time as a 64-bit counter in microseconds. SysTime divides
/// that value by 1000 and stores the result in ms_u64. Integer division discards
/// each partial millisecond rather than rounding.
///
/// The counter starts at zero after the controller starts or resets. It does
/// not represent the ECU's persistent operating age. To detect a system-time
/// counter overrun during long operating periods, applications can also evaluate
/// bds_sys_getAge.
///
/// This wrapper uses the trusted-partition BDS API. bds_sys_getTime is suitable
/// for trusted partitions; applications in untrusted partitions must call
/// bds_sys_getTime_ffi and handle the FFI access requirements described by
/// the BODAS library.
///
/// Code example:
///
///     PROGRAM appl_10ms_task
///     VAR
///         systemTime_fb : SysTime;
///         systemTime_ms_u64 : ULINT := 16#00000000_00000000;
///     END_VAR
///
///     systemTime_fb();
///     systemTime_ms_u64 := systemTime_fb.ms_u64;
///
/// Call SysTime once per required application cycle. If the application needs
/// microsecond resolution, use bds_sys_getTime directly.
{attribute 'analysis' := '-57, -140'}
FUNCTION_BLOCK SysTime
VAR_INPUT
END_VAR
VAR_OUTPUT
	/// Controller system time since the last reset in whole milliseconds.
	/// This value stores us_u64 divided by 1000.
	ms_u64 : ULINT;
END_VAR
VAR
	/// Controller system time that bds_sys_getTime reports, in microseconds.
	us_u64 : ULINT;
END_VAR

(* --- Implementation --- *)
(* Track the controller system-time counter in microseconds. *)
us_u64 := bds_sys_getTime();
(* Integer division produces the whole-millisecond output. *)
ms_u64 := us_u64 / ULINT#1000;
