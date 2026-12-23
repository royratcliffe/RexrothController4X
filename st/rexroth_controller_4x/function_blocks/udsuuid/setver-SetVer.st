(* --- Interface --- *)
METHOD SetVer
VAR_INPUT
	maj_u8 : USINT;
	min_u8 : USINT;
END_VAR
VAR
	load_l : BOOL;
END_VAR

(* --- Implementation --- *)
load_l := Load(16, maj_u8) AND Load(17, min_u8);
