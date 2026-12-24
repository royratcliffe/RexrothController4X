(* --- Interface --- *)
/// Reports the total operating age of the ECU in whole hours.
///
/// SysAge calls bds_sys_getAge once on each execution and divides the
/// minute value by 60. Integer division discards the partial hour rather than
/// rounding to the nearest hour.
///
/// bds_sys_getAge provides a persistent operating-time counter. It increments once
/// per minute and saves the value in non-volatile memory approximately every
/// 30 minutes. The counter cannot reset. It does not represent system "up time"
/// since the last controller reset; it represents the ECU's total operating
/// time.
///
/// The ECU saves operating time on an ignition-off event. It does not save
/// operating time if the ECU power supply switches off. Consequently, the
/// counter may omit the last few minutes after an unexpected loss of supply.
///
/// This wrapper uses the trusted-partition BDS API. bds_sys_getAge is suitable
/// for trusted partitions; applications in untrusted partitions must call
/// bds_sys_getAge_ffi and handle the FFI access requirements described by
/// the BODAS library.
///
/// Code example:
///
///     PROGRAM appl_10ms_task
///     VAR
///         operatingAge_fb : SysAge;
///         operatingAge_h_u32 : UDINT := 16#00000000;
///     END_VAR
///
///     operatingAge_fb();
///     operatingAge_h_u32 := operatingAge_fb.h_u32;
///
/// Call SysAge once per required application cycle. If the application needs
/// the original minute value, use bds_sys_getAge directly. To convert minutes
/// to hours, divide by 60 as shown by this function block.
{attribute 'analysis' := '-57'}
FUNCTION_BLOCK SysAge
VAR_INPUT
END_VAR
VAR_OUTPUT
	/// Total operating age in whole hours. This value stores m_u32 divided by
	/// 60 and discards partial hours.
	h_u32 : UDINT;
END_VAR
VAR
	/// Total operating time that bds_sys_getAge reports, in minutes.
	m_u32 : UDINT;
END_VAR

(* --- Implementation --- *)
(* Track the persistent ECU operating-age counter in minutes. *)
m_u32 := bds_sys_getAge();
(* Integer division produces the whole-hour output. *)
h_u32 := m_u32 / UDINT#60;
