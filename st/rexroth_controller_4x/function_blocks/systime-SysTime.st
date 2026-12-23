(* --- Interface --- *)
{attribute 'analysis' := '-57'}
FUNCTION_BLOCK SysTime
VAR_INPUT
END_VAR
VAR_OUTPUT
	ms_u64 : ULINT;
END_VAR
VAR
	us_u64 : ULINT;
END_VAR

(* --- Implementation --- *)
us_u64 := bds_sys_getTime();
ms_u64 := us_u64 / ULINT#1000;
