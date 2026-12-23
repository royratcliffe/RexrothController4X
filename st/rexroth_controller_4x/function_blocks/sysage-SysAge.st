(* --- Interface --- *)
{attribute 'analysis' := '-57'}
FUNCTION_BLOCK SysAge
VAR_INPUT
END_VAR
VAR_OUTPUT
	h_u32 : UDINT;
END_VAR
VAR
	m_u32 : UDINT;
END_VAR

(* --- Implementation --- *)
m_u32 := bds_sys_getAge();
h_u32 := m_u32 / UDINT#60;
