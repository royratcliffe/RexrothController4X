(* --- Interface --- *)
/// Adds an object to the local fan-out; does not register a BDS trampoline.
FUNCTION registerCallback : BOOL
VAR_INPUT
	itf   : __SYSTEM.IQueryInterface;
	/// Zero disables filtering. Each callback family interprets non-zero bits.
	flags : BYTE := 0;
END_VAR

(* --- Implementation --- *)
registerCallback := g_callbackFanout.RegisterInterface(itf, flags);
