(* --- Interface --- *)
METHOD RegisterCallback : BOOL
VAR_INPUT
	itf              : __SYSTEM.IQueryInterface;
	callbackFanout_e : E_CallbackFanout;
END_VAR

(* --- Implementation --- *)
RegisterCallback := registeredInterfaces.RegisterInterface(itf, TO_BYTE(callbackFanout_e));
