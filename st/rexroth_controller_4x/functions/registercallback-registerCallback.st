(* --- Interface --- *)
FUNCTION registerCallback : BOOL
VAR_INPUT
	itf   : __SYSTEM.IQueryInterface;
	flags : BYTE := 0;
END_VAR

(* --- Implementation --- *)
registerCallback := g_CallbackFanout_fb.RegisterCallback(itf, flags);
