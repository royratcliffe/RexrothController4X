(* --- Interface --- *)
METHOD UnregisterCallback : BOOL
VAR_INPUT
	itf              : I_BdsCanRxCallback;
	callbackFanout_e : E_CallbackFanout;
END_VAR

(* --- Implementation --- *)
UnregisterCallback := registeredInterfaces.UnregisterInterface(itf, TO_BYTE(callbackFanout_e));
