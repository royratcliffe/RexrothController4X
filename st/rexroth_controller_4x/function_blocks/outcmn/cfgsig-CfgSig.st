(* --- Interface --- *)
/// Configures the signal for the output to control. This method sets the signal
/// identifier for the output to control. The signal identifier is typically
/// assigned by the connector and determines which signal the output will
/// control. The signal identifier must be valid for the output to function
/// correctly.
///
/// Beware that binding an incorrect signal identifier may lead to unexpected
/// behaviour. Do not re-bind the signal identifier once it has been set.
/// Re-binding retains the previously-applied diagnostic settings, and other
/// cached configurations, which may lead to inconsistent behaviour.
METHOD CfgSig
VAR_INPUT
	/// Connector-assigned signal identifier of the output to control
	signal_e : USINT;
END_VAR

(* --- Implementation --- *)
THIS^.signal_e := signal_e;
