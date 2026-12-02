(* --- Interface --- *)
METHOD UnregisterCanRxCallback : BOOL
VAR_INPUT
	itf : I_BdsCanRxCallback;
END_VAR

(* --- Implementation --- *)
UnregisterCanRxCallback := registeredInterfaces.UnregisterInterface(itf);
