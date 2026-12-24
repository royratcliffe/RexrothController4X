(* --- Interface --- *)
/// Removes a local callback registration without changing BDS registration.
FUNCTION unregisterCallback : BOOL
VAR_INPUT
	itf   : __SYSTEM.IQueryInterface;
	/// Use the same flags as in the original registration.
	flags : BYTE := 0;
END_VAR

(* --- Implementation --- *)
unregisterCallback := g_callbackFanout.UnregisterInterface(itf, flags);
