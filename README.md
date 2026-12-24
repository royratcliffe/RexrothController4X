# Rexroth Controller 4X

RexrothController4X is a CODESYS library for applications running on Bosch
Rexroth RC40 and RC41 controllers. Here, `RC4X` is a placeholder for the RC4x
series, with `X` standing in for the model-specific digit (such as `0` in
`RC40` or `1` in `RC41`). The library uses CANNY registered interfaces to
fan BDS CAN frames and UDS RoutineControl F000 requests out to callback
objects.

This library adds a layer of "sugar" to sweeten development with the
RC4X. The IEC Structured Text keeps BDS C API calls, function-block state,
callbacks, and CANNY interfaces explicit and type-checked, while
remaining easy to inspect, edit, and maintain alongside the extracted
`.st` sources. This makes the library predictable on RC4X controllers
and avoids introducing an additional runtime layer or language boundary.

The library source is stored as Structured Text beneath `st/`. The CODESYS
project data is stored beneath `project/`.

## Features

- Registers BDS CAN receive trampolines for CAN channels 1 through 4.
- Dispatches received CAN frames to objects implementing `I_CanRx`.
- Supports optional callback filtering with channel or subservice flags.
- Provides UDS RoutineControl F000 callback fan-out through
  `I_UdsRoutineF000`.
- Includes Python and PowerShell utilities for extracting and updating
  CODESYS project objects, formatting JSON objects, updating versions,
  dumping SDO writes, and creating releases.

## Requirements

- A Bosch Rexroth CODESYS 4x controller environment.
- The BDS CAN APIs used by the library.
- CANNY IEC library support for `CANNY.RegisteredInterfaces`.
- CODESYS for opening and compiling the project.

The Python utilities require Python 3.9 or later. They use only the Python
standard library.

## Library structure

| Path | Purpose |
| --- | --- |
| `st/rexroth_controller_4x/` | Extracted library source |
| `st/rexroth_controller_4x/interfaces/i_canrx` | CAN receive callback interface |
| `st/rexroth_controller_4x/interfaces/i_udsroutinef000` | UDS RoutineControl F000 callback interface |
| `st/rexroth_controller_4x/functions` | CAN/UDS trampolines and callback registration |
| `st/rexroth_controller_4x/function_blocks/canrxlogger` | Example CAN receive callback implementation |
| `project/` | CODESYS `.object` project data |
| `.vscode/` | CODESYS helper scripts and VS Code tasks |

The library namespace is `RC4x`.

## System operating age

`SysAge` wraps the BDS `bds_sys_getAge` API and exposes the ECU's persistent
operating age in whole hours. The underlying counter tracks minutes,
increments once per minute, and cannot reset. The function block performs
integer division, so `h_u32` discards each partial hour rather than rounding.

The ECU saves the operating age periodically and on ignition-off events. It
does not guarantee inclusion of minutes elapsed after an unexpected ECU
power-supply loss. The operating age does not indicate uptime since the most
recent controller reset.

```iecst
PROGRAM appl_10ms_task
VAR
    operatingAge_fb    : SysAge;
    operatingAge_h_u32 : UDINT := 16#00000000;
END_VAR

operatingAge_fb();
operatingAge_h_u32 := operatingAge_fb.h_u32;
```

Call the block once per application cycle. Use the block in trusted
partitions. Applications in untrusted partitions must call
`bds_sys_getAge_ffi` instead.

## System time

`SysTime` wraps the BDS `bds_sys_getTime` API and exposes controller uptime
since the last reset in whole milliseconds. The underlying 64-bit counter
returns microseconds and starts at zero after the controller starts or resets.
The function block performs integer division, so `ms_u64` discards each partial
millisecond rather than rounding.

Use `bds_sys_getAge` as well when a long operating period could cause the
system-time counter to overflow. The operating-age counter helps applications
detect that event. `SysTime` does not provide the persistent ECU operating age;
use `SysAge` for that value.

```iecst
PROGRAM appl_10ms_task
VAR
    systemTime_fb      : SysTime;
    systemTime_ms_u64  : ULINT := 16#0000000000000000;
END_VAR

systemTime_fb();
systemTime_ms_u64 := systemTime_fb.ms_u64;
```

Call the block once per application cycle. Use the block in trusted partitions.
Applications in untrusted partitions must call `bds_sys_getTime_ffi` instead.

## UDS UUID configuration

`UdsUUID` configures the Universal Unique Identifier that UDS data identifier
`16#F19E` exposes for ODX identification. The block supplies an 18-byte
`USINT` array to `bds_uds_setUUID`.

Call the block once during application setup. `UdsUUID` retains `set_l` after
the call and does not repeat the setup. Run the API from a trusted partition;
the BODAS API does not support untrusted partitions or FFI access.

Replace `data_au8` with the UUID assigned to the application. The
`result_u8` output reports `16#00` for success or `16#01` for an invalid
pointer.

```iecst
PROGRAM appl_startup
VAR
    udsUUID_fb    : UdsUUID;
    uuidResult_u8 : USINT;
END_VAR

udsUUID_fb();
uuidResult_u8 := udsUUID_fb.result_u8;

IF uuidResult_u8 = 16#00 THEN
    (* The UUID configuration succeeded. *)
END_IF
```

### UdsUUID methods

Configure the 18-byte UUID before the block calls `bds_uds_setUUID`. The block
executes that API once, then `set_l` prevents further configuration or calls.

| Member | Purpose |
| --- | --- |
| `Load(off_u8, val_u8) : BOOL` | Writes one byte at a zero-based offset from 0 through 17. Returns `TRUE` after a successful write. |
| `SetVer(maj_u8, min_u8)` | Writes the major byte at offset 16 and the minor byte at offset 17. |
| `VerMaj` | Reads the major-version byte at offset 16. |
| `VerMin` | Reads the minor-version byte at offset 17. |

```iecst
PROGRAM appl_startup
VAR
    udsUUID_fb    : UdsUUID;
END_VAR

IF NOT udsUUID_fb.Load(0, 16#AA) THEN
    (* Handle an invalid offset or an already-applied UUID. *)
END_IF

udsUUID_fb.SetVer(
    maj_u8 := 16#01,
    min_u8 := 16#02
);

udsUUID_fb();

IF udsUUID_fb.result_u8 = 16#00 THEN
    (* VerMaj returns 16#01 and VerMin returns 16#02. *)
END_IF
```

## Function block inheritance

The input and output function blocks inherit shared signal binding and
execution behaviour from `InCmn` and `OutCmn`. Use `CfgSig` to set the
connector-assigned input or output signal identifier. Do not rebind an output
block: its cached diagnostic and other configurations are retained.

`InPwm` calculates pulses per cycle modulo 32,768 for its 15-bit counter.
The result is unambiguous only when fewer than 32,768 pulses occur between
readings. A failed read still replaces the cached pulse count, so the next
successful delta is not necessarily measured from the last successful read.

![InCmn function block inheritance](_doc/images/incmn-inheritance.svg)

![OutCmn function block inheritance](_doc/images/outcmn-inheritance.svg)

The editable PlantUML sources are
[`incmn-inheritance.puml`](_doc/incmn-inheritance.puml) and
[`outcmn-inheritance.puml`](_doc/outcmn-inheritance.puml).

## Digital output function block

`OutDig` wraps the BDS digital-output `cfgDiag`, `set`, `get`, and `rstErr`
APIs. Use `CfgSig` to supply the connector-assigned output signal identifier.
`statusDiag_b` contains diagnostic status bits, while `statusApi_e` records
the status of the latest BDS call. Compare `statusApi_e` with
`bds_outCmn_ok_E` before treating a call as successful.

Use `Set(flgEna_l)` to request the output state, where `TRUE` requests ON and
`FALSE` requests OFF. The protected `Get()` method refreshes `stFlgEna_l` and
`iAct_mA_u16` during block execution when polling is enabled.
`RstErr()` calls `bds_outDig_rstErr` to clear detected faults and request that
the output be unlocked. A fault must first clear, and a high-power output may
require a two-second reactivation wait after a hot short circuit or
over-current fault.

The diagnostic methods configure options for the selected output. Their
`ena_l` argument is an enable flag:

| Method | `TRUE` | `FALSE` |
| --- | --- | --- |
| `EnaCntlAndDiag` | Enable output control and diagnostics | Disable the output and its diagnostics |
| `EnaFullDiag` | Enable full diagnostics and test pulses | Disable full diagnostics and test pulses |
| `EnaOpenLoadDetn` | Enable open-load detection | Disable open-load detection |
| `EnaNonHotSCDetn` | Enable non-hot short-circuit detection | Disable non-hot short-circuit detection |

The requested disable flags initially default to `FALSE`; the block applies
settings when requested and cached values differ. Pending configuration changes
take priority over polling, even when `EN` is `FALSE`, and are retried on
subsequent executions if the BDS call fails. Configure outputs that should be
inactive during start-up before that execution. Disabling test pulses is
supported only for high-power outputs and reduces fault detection and healing.
Disabling open-load or non-hot short-circuit detection prevents those faults
from being detected and healed.

`get` provides the output's commanded state, measured current, diagnostic bits,
and API status; current measurement is available only on high-power outputs.
Use the diagnostic status to check for faults before resetting or re-enabling
an output.

See the [OutDig execution diagram](_doc/images/outdig-state.svg) and its
[PlantUML source](_doc/outdig-state.puml).

## Registering a CAN callback

Implement `I_CanRx` by defining `CanRxCallback`:

```iecst
METHOD CanRxCallback
VAR_INPUT
    chnl_e      : bds_can_Chnl_te;
    format_u8   : USINT;
    id_u32      : UDINT;
    numBytes_u8 : USINT;
    data_pau8   : POINTER TO USINT;
END_VAR
```

Register the callback object using `registerCallback`:

```iecst
xRegistered := registerCallback(
    itf := callbackInterface,
    flags := 0
);
```

A zero `flags` value registers the callback for every CAN channel and every
UDS RoutineControl subservice. Use the same non-zero mask when registering and
unregistering a callback:

```iecst
xRegistered := registerCallback(
    itf := callbackInterface,
    flags := callbackMask
);

xUnregistered := unregisterCallback(
    itf := callbackInterface,
    flags := callbackMask
);
```

Both registration functions use the shared `g_callbackFanout`
`CANNY.RegisteredInterfaces` instance. `unregisterCallback` takes the same
interface and filter flags as `registerCallback`.

## Explicit trampoline registration

Registering a callback object only adds it to the local interface fan-out.
Applications must explicitly register each required BDS trampoline after the
BDS APIs are available. This separation allows an application to enable CAN
channels individually.

Register a CAN channel by passing its `bds_can_Chnl_te` value:

```iecst
err_u16 := can_registerRxTrampoline(
    chnl_e := bds_can_Chnl_te.BDS_CAN_1_D
);

IF err_u16 <> 0 THEN
    // Handle the BDS CAN registration error.
END_IF
```

Repeat the call for each CAN channel that the application uses. Supported
values are `BDS_CAN_1_D` through `BDS_CAN_4_D`; an unsupported channel returns
`BDS_CAN_ERR_CFG_NOTALLOWED_DU16`.

Register the UDS Routine Control `16#F000` trampoline once during application
initialisation from a trusted partition. BDS uses the same trampoline for
`startRoutine`, `stopRoutine` and `requestRoutineResults`.

```iecst
err_u8 := uds_registerRoutineF000Trampoline();

IF err_u8 <> 0 THEN
    // Handle the BDS UDS registration error.
END_IF
```

The F000 registration function returns a `USINT`: `0` means success and `1`
means BDS rejected the callback pointer. The CAN registration function returns
a `UINT`. Check the status before registering callback objects that depend on
these BDS services.

## Callback behaviour

When BDS receives a frame, the corresponding CAN trampoline forwards the frame
fields to `can_fanOutRx`. The fan-out iterates through the registered
interfaces and calls `CanRxCallback` on matching objects.

The callback receives:

- `chnl_e`: receiving BDS CAN channel.
- `format_u8`: frame format.
- `id_u32`: CAN identifier.
- `numBytes_u8`: number of bytes in the frame.
- `data_pau8`: pointer to the frame data.

## UDS RoutineControl F000 callbacks

Implement `I_UdsRoutineF000` and define `UdsRoutineF000Callback`:

```iecst
METHOD UdsRoutineF000Callback : BOOL
VAR_INPUT
    dataIn1_u8    : BYTE;
    status_u8     : BYTE;
    dataOut1_pu8  : POINTER TO BYTE;
    errorCode_pu8 : POINTER TO BYTE;
    subService_u8 : BYTE;
END_VAR
```

Register the object with `registerCallback`. The library fans out start,
stop, and request-results subservices for routine identifier F000. Set the
BDS response status with `bds_uds_setCallbackStatus` before returning.

The callback return value controls fan-out only: return TRUE after processing
to stop subsequent callbacks, or FALSE to allow the fan-out to continue.

## CODESYS development utilities

Run the repository utilities from the repository root:

```powershell
# Extract Structured Text into st/
python .vscode\extract_st.py

# Preview or apply extracted source updates to project objects
python .vscode\update_st.py --dry-run
python .vscode\update_st.py

# Run the Python unit tests
python -m unittest discover -v -s .vscode -t .
```

The VS Code tasks beneath `.vscode/tasks.json` also provide extraction,
watching, formatting, version, release, and test commands. See
[.vscode/README.md](.vscode/README.md) for utility usage and prerequisites.

## Licence

The entire repository is licensed under the MIT licence; see [LICENSE](LICENSE).
Structured Text sources include an SPDX licence identifier.
