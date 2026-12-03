(* --- Interface --- *)
FUNCTION unregisterCallback : BOOL
VAR_INPUT
	itf   : __SYSTEM.IQueryInterface;
	flags : BYTE := 0;
END_VAR

(* --- Implementation --- *)
unregisterCallback := g_CallbackFanout_fb.UnregisterCallback(itf, flags);
