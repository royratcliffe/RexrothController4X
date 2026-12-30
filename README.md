# Rexroth Controller 4X

RexrothController4X is a CODESYS library for applications running on Bosch
Rexroth RC40 and RC41 controllers. Here, `RC4X` is a placeholder for the RC4x
series, with `X` standing in for the model-specific digit (such as `0` in
`RC40` or `1` in `RC41`). The library wraps Bosch Rexroth BODAS APIs for
I/O, system counters and diagnostics. It uses CANNY registered interfaces to
dispatch classic CAN, UDS and ISOBUS events to application objects.

This library adds a layer of "sugar" to sweeten development with the
RC4X. The IEC Structured Text keeps BDS C API calls, function-block state,
callbacks, and CANNY interfaces explicit and type-checked, while
remaining easy to inspect, edit, and maintain alongside the extracted
`.st` sources. This makes the library predictable on RC4X controllers
and avoids introducing an additional runtime layer or language boundary.

The library source is stored as Structured Text beneath `st/`. The CODESYS
project data is stored beneath `project/`.

## Features

- Dispatches classic CAN receive and bus-off events on channels 1 through 4.
- Dispatches UDS fixed- and dynamic-length DID reads and writes, RoutineControl
  F000 and F001, VIN and SecurityAccess callbacks. Supports optional filtering
  by CAN channel, DID prefilter or routine subfunction.
- Dispatches ISOBUS address-claim and DM3/DM11 notifications for instances 1
  through 10.
- Wraps digital, current, resistance, phase and frequency inputs, and digital,
  PWM and closed-loop voltage outputs.
- Exposes controller uptime, persistent operating age and UDS ODX UUID setup.
- Includes Python and PowerShell utilities for extracting and updating
  CODESYS project objects, formatting JSON objects, updating versions,
  dumping SDO writes, and creating releases.

## Requirements

- A Bosch Rexroth CODESYS 4x controller environment.
- The BODAS RC18-12/27-18/40 API library and an easyConfig configuration for
  the target signals and diagnostics. Follow each BDS API's partition rules;
  the wrappers do not switch to FFI variants automatically.
- CANNY IEC library support for `CANNY.RegisteredInterfaces`.
- CODESYS for opening and compiling the project.

The Python utilities require Python 3.9 or later. They use only the Python
standard library.

## Library structure

| Path | Purpose |
| --- | --- |
| `st/rexroth_controller_4x/` | Extracted library source |
| `st/rexroth_controller_4x/interfaces/i_canrx` | CAN receive callback interface |
| `st/rexroth_controller_4x/interfaces/i_canbusoff` | CAN bus-off callback interface |
| `st/rexroth_controller_4x/interfaces/i_overwriteophrs` | UDS environment-data timestamp callback interface |
| `st/rexroth_controller_4x/interfaces/i_uds*` | UDS DID, RoutineControl, VIN and SecurityAccess callback interfaces under `Interfaces` in the CODESYS project |
| `st/rexroth_controller_4x/interfaces/i_isobuscaaddrinfo` and `i_isobuserrclr` | ISOBUS notification interfaces |
| `st/rexroth_controller_4x/functions` | CAN, UDS, ISOBUS and system trampolines and callback registration under `Rexroth Controller 4X > Functions` in the CODESYS project |
| `st/rexroth_controller_4x/function_blocks/canrxlogger` | Example CAN receive callback implementation |
| `project/` | CODESYS `.object` project data |
| `.vscode/` | CODESYS helper scripts and VS Code tasks |

The library namespace is `RC4x`.

## System operating age

`SysAge` wraps the BDS `bds_sys_getAge` API and exposes the ECU's persistent
operating age in whole hours. The underlying counter tracks minutes,
increments once per minute, and cannot reset. The function block performs
integer division, so `h_u32` discards each partial hour rather than rounding.

The ECU saves the operating age every 30 minutes and on ignition-off events.
It can lose minutes since the last save if the ECU supply drops before an
ignition-off save. The operating age does not indicate uptime since the most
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

BDS recommends checking `bds_sys_getAge` as well if the application needs to
detect a system-time counter overrun. Use `SysAge` for the persistent
operating age in whole hours.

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

## Diagnostic environment-data timestamp

Implement `I_OverwriteOpHrs` to supply a replacement timestamp for the
environment data reported by UDS service `16#1904`. `OverwriteOpHrsCbk`
receives a writable `POINTER TO UDINT`; use it only during the callback.
This changes the diagnostic timestamp, not the ECU's persistent
operating-hours counter reported by `SysAge`.

Add the provider with `registerCallback` and check its return value.
`sys_trampolineOverwriteOpHrs` calls matching `I_OverwriteOpHrs` providers
in registry order, regardless of filter flags, and stops at the first `TRUE`.
Return `TRUE` after writing the timestamp, or `FALSE` without writing it
to let the next provider try.

This only registers the object locally. `sys_regOverwriteOpHrsTrampoline`
is not provided: the BODAS 3.0.1 `bds_sys_regOverwriteOpHrsCbk` declaration
takes a `UINT`, which CODESYS rejects as a destination for the trampoline
address. Do not truncate the address to register it. BDS registration
requires a supported callback signature and must run from `OsIniProc` in
a trusted partition. Without BDS registration, BDS supplies the timestamp.

## UDS UUID configuration

`UdsUUID` configures the Universal Unique Identifier that UDS data identifier
`16#F19E` exposes for ODX identification. The block supplies an 18-byte
`USINT` array to `bds_uds_setUUID`.

Call the block once during application setup. `UdsUUID` retains `set_l` after
the call and does not repeat the setup. Run the API from a trusted partition;
the BODAS API does not support untrusted partitions or FFI access.

Use `Load` to replace the example bytes with the application's assigned
identifier before the first block execution. Read `result_u8` after that
execution: `16#00` means success and `16#01` means BDS rejected the pointer.
The block does not retry after an error.

### UdsUUID methods

Configure the 18-byte UUID before the block calls `bds_uds_setUUID`. The block
executes that API once, then `set_l` prevents further configuration or calls.

| Member | Purpose |
| --- | --- |
| `Load(off_u8, val_u8) : BOOL` | Writes one byte at an offset from 0 through 17. Returns `FALSE` for an invalid offset or after the first registration attempt. |
| `SetVer(maj_u8, min_u8)` | Writes the major byte at offset 16 and the minor byte at offset 17. |
| `VerMaj` | Reads the major-version byte at offset 16. |
| `VerMin` | Reads the minor-version byte at offset 17. |

This example shows a single byte write. Supply the rest of the assigned
identifier before calling the block in an application.

```iecst
PROGRAM appl_startup
VAR
    udsUUID_fb    : UdsUUID;
END_VAR

IF udsUUID_fb.Load(0, 16#AA) THEN
    // Load the remaining identifier bytes before the first execution.
    udsUUID_fb.SetVer(maj_u8 := 16#01, min_u8 := 16#02);
    udsUUID_fb();
    IF udsUUID_fb.result_u8 <> 16#00 THEN
        // Handle the BDS registration error.
    END_IF
ELSE
    // Handle a rejected byte write.
END_IF
```

## Function block inheritance

The input and output function blocks inherit shared signal binding and
execution behaviour from `InCmn` and `OutCmn`. Use `CfgSig` to set the
connector-assigned input or output signal identifier. Do not rebind an output
block: it retains its cached diagnostic and other configurations.

### Input measurements

| Block | BDS measurement and prerequisites |
| --- | --- |
| `InDig` | Digital state; no threshold configuration. `CfgPull` changes the pull type and current on supported inputs. |
| `InIuA` | Analogue current in microamps; BDS measures 0 to 24 mA with the shunt active. Switch the shunt off before calling `CfgPull`. |
| `InR` | Resistance in ohms (20 to 400,000). BDS uses 700,000 for an open load or short to battery. |
| `InPha` | Buffered phase offsets and periods in nanoseconds. Configure the phase channel in easyConfig. BDS reports up to 20 new samples per read. |
| `InPwm` | Frequency in decihertz, duty cycle in parts per thousand and a 15-bit pulse count. Configure the frequency input in easyConfig. |

Bind the input before its first read. Use `ENO` after a polling cycle to check
the measurement status. When `EN` is `FALSE`, the input does not poll and `ENO`
can still reflect the previous status.

```iecst
VAR
    resistance_fb      : InR;
    resistance_ohm_u32 : UDINT;
END_VAR

// During initialisation, use the connector-assigned resistance input ID.
resistance_fb.CfgSig(signal_e := resistanceSignal_e);

// During cyclic execution:
resistance_fb();
IF resistance_fb.ENO THEN
    resistance_ohm_u32 := resistance_fb.r_ohm_u32;
END_IF
```

`InPwm` calculates pulses per cycle modulo 32,768 for its 15-bit counter.
The result is unambiguous only when fewer than 32,768 pulses occur between
readings. A failed read still replaces the cached pulse count, so the next
successful delta is not necessarily measured from the last successful read.

![InCmn function block inheritance](_doc/images/incmn-inheritance.svg)

![OutCmn function block inheritance](_doc/images/outcmn-inheritance.svg)

The editable PlantUML sources are
[`incmn-inheritance.puml`](_doc/incmn-inheritance.puml) and
[`outcmn-inheritance.puml`](_doc/outcmn-inheritance.puml).

## Output function blocks

### Digital output

`OutDig` wraps the BDS digital-output `cfgDiag`, `set`, `get`, and `rstErr`
APIs. Use `CfgSig` to supply the connector-assigned output signal identifier.
`statusDiag_b` contains diagnostic status bits, while `statusApi_e` records
the status of the latest BDS call. Compare `statusApi_e` with
`bds_outCmn_ok_E` before treating a call as successful.

Use `Set(flgEna_l)` to request the output state, where `TRUE` requests ON and
`FALSE` requests OFF. The protected `Get()` method refreshes `stFlgEna_l` and
`iAct_mA_u16` during block execution when `EN` permits polling and no
diagnostic configuration takes priority.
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
take priority over polling, even when `EN` is `FALSE`. The block retries a
failed configuration on subsequent executions. Configure outputs that should be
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

### PWM and closed-loop voltage

- `OutPwm` provides the base for PWM outputs. Use `SetDutyCycle` with 0 to
  1,000 parts per thousand, or use `SetCurrent` in closed-loop current mode on
  a proportional output with current measurement. `CfgPeriod` takes
  microseconds; the valid range depends on the output type. Dither requires
  closed-loop current mode and a 1 ms period. A fault can lock the output
  without clearing the setpoint.
- `OutClcU` requests an absolute voltage with `SetVoltage` (mV) or a PVG
  battery-voltage ratio with `SetPercUBat` (parts per thousand). PVG requires
  an external load. BDS can limit a non-zero absolute PVG setpoint to 25–75%
  of actual battery voltage without reporting a clamp. A zero setpoint
  switches off the output and allows voltage read-back as an analogue input.
  The inherited diagnostic configuration flags do not change the hardware
  diagnostics for `OutClcU`.

Both blocks report BDS success through their configuration and setpoint
methods. A successful call does not confirm the measured output.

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

Zero `flags` disables filtering for the interfaces the object implements.
For CAN, bit 0 selects channel 1, through bit 3 for channel 4. For F000,
bits 1, 2 and 3 select start, stop and request results respectively.
For DID handlers, non-zero flags match any shared bit with the XOR of the
DID's high and low bytes. This is a prefilter, not an exact DID match.
Use the same mask when registering and unregistering a callback:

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

Register a classic CAN receive channel from a trusted partition by passing
its `bds_can_Chnl_te` value:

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

Use `can_registerBusOffTrampoline` with the same channel argument to enable
the optional `I_CanBusOff` notification. BDS recovers from bus-off
automatically. BDS executes receive callbacks on core 0 at higher priority
than user tasks and skips frames that match a receive databox.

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

## UDS callback contract

The method's `BOOL` return controls fan-out, not the diagnostic response.
Return `TRUE` to claim the request, including if you reject it or report it
as pending. Return `FALSE` without modifying application state, the response
status or the BDS buffers so another handler can try.

Where required by the BDS callback, set the diagnostic response with
`bds_uds_setCallbackStatus`: `0` for positive, `1` for negative, or `16#10`
for pending. A native return value or an error-code byte does not replace
that status. For a pending response, BDS calls the callback again with the
same parameters. Do not retain BDS buffer pointers between invocations.

If no handler claims the request, the trampolines behave as follows:

| Callback | What the trampoline does |
| --- | --- |
| DID read/write, RoutineControl F000, SecurityAccess EvalKey | Returns without a value and leaves the BDS response status unchanged. |
| DID read length | Returns `0` without setting the BDS response status. |
| DID write length, RoutineControl F001, VIN read | Returns `1` without setting the BDS response status. |
| VIN length, VIN write | Sets the BDS response status to `1`; VIN length returns `0` and VIN write returns `1`. |
| SecurityAccess GetSeed | Sets the BDS response status to `1`. |

## UDS DID callbacks

Configure DIDs in easyConfig, including their data sizes and access rules.
Implement `I_UdsDidRead` to fill the BDS response buffer or `I_UdsDidWrite`
to consume the request buffer. Register the object with `registerCallback`
and call `uds_registerDidReadTrampoline` or `uds_registerDidWriteTrampoline`
once during initialisation from a trusted partition. Both registration
functions return `USINT`: `0` means success and `1` means an invalid pointer.

Always check the full `activeDid_u16` before accessing a buffer. The DID
prefilter applies to both fixed- and dynamic-length callbacks and can match
more than one DID.

- **Fixed-length read/write:** the callback has no length argument. Use only
  the configured number of bytes in `data_pu8`.
- **Dynamic-length read:** register `uds_registerDidReadLenTrampoline`
  and implement `I_UdsDidReadLen` to supply `dataLen_u16`, not the payload.
  The trampoline writes this byte count through the BDS length pointer and
  returns the same value.
- **Dynamic-length write:** register `uds_registerDidWriteLenTrampoline`
  and implement `I_UdsDidWriteLen`. Validate the supplied `dataLen_u16`
  before using the request buffer. `errorCode_pu8` is the BDS error-code
  byte; `result_u16` is the native callback return value when you claim the
  request.

## UDS RoutineControl callbacks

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

Register the object with `registerCallback`. For F000 and F001,
`subService_u8` is the request code: `16#01` for start, `16#02` for stop,
and `16#03` for request results. A non-zero registration mask selects these
subfunctions with bits 1, 2 and 3 respectively; the mask is not passed to
the method. `status_u8` is input from BDS, not the response status.

For F001, implement `I_UdsRoutineF001` and call
`uds_registerRoutineF001Trampoline`. Its flags select the same subfunctions
as F000. The `result_u8` method output is passed back as the native F001
callback's return value; it does not replace the BDS response status.

## UDS VIN and SecurityAccess callbacks

| Interface | Trampoline registration | Role |
| --- | --- | --- |
| `I_UdsVin` | `uds_registerVinTrampoline` | VIN read and write for DID `16#F190`; BDS registers both callbacks together. |
| `I_UdsVinLen` | `uds_registerVinLenTrampoline` | VIN length callback before the read. |
| `I_UdsSecurityAccess` | `uds_registerGetSeedTrampoline` and `uds_registerEvalKeyTrampoline` | Routes seed generation and key validation to the application's configured provider. |

Add providers with `registerCallback` and check its result before enabling
the BDS trampolines from a trusted partition during initialisation. Both VIN
registration functions return `bds_udsCmn_statusApi_te`; the SecurityAccess
registration functions return `USINT` (`0` on success, `1` for an invalid
pointer). VIN and SecurityAccess ignore the local filter flags.

The VIN read and write methods have no buffer-length argument. Read or
write only the configured VIN length (at most 17 bytes). The VIN length
method receives the BDS length pointer directly: it writes the byte count
through `dataLen_pu16` and sets `result_u16` separately for the native BDS
return. The trampoline does not copy `result_u16` into the pointed-to value.

For SecurityAccess, dispatch by the BDS diagnostic instance and security
level configured for your application provider. `UdsGetSeedCallback` writes
the response buffer within the requested `seedLen_u8`; `UdsEvalKeyCallback`
uses the received key buffer read-only, bounded by `keyLen_u8`. The library
does not implement a seed or key algorithm, and `TRUE` only stops dispatch;
it does not grant access.

### UDS callbacks without wrappers

- **General RoutineControl**: the BODAS 3.0.1 example declares no subfunction
  argument but then uses one. The native callback signature needs confirmation
  before a trampoline can forward its arguments safely.
- **CommunicationControl**: the BODAS 3.0.1 registration declarations list
  a pointer but do not specify the callback parameter or return types.
  The vendor prototypes are needed before adding trampolines.

## ISOBUS notifications

Add the subscriber with `registerCallback` and check its result. Then
register the BDS trampolines during initialisation in a trusted partition
for each configured instance you want to monitor (1 through 10).

| Interface | BDS trampoline registration | Notification |
| --- | --- | --- |
| `I_IsobusCaAddrInfo` | `isobus_registerCaAddrInfoTrampoline(instanceNum_u8)` | `IsobusCaAddrInfoCbk` receives the address-claim event type, claimed address and a pointer to the eight-byte controller application NAME. |
| `I_IsobusErrClr` | `isobus_registerErrClrTrampoline(instanceNum_u8)` | `IsobusDm3Cbk` and `IsobusDm11Cbk` report receipt of DM3 and DM11. BDS handles error clearing; these callbacks only provide notifications. |

Call the address-claim registration before `bds_isobus_initComm`. It returns
the BDS status (`0` on success), or the BDS invalid-instance code if the
requested instance is outside 1 through 10. For error-clear notifications,
both are enabled by default; set `dm3_l` or `dm11_l` to `FALSE` to omit that
callback. Use named arguments when omitting an optional input, for example
`isobus_registerErrClrTrampoline(instanceNum_u8 := 10, dm3_l := FALSE)`.
The function returns the vendor `BOOL` unchanged on registration, and
returns `FALSE` without calling BDS for an out-of-range instance or if both
notifications are disabled.

The trampolines pass the instance number to every subscriber implementing
the corresponding interface. They ignore registration flags; check
`instanceNum_u8` in the subscriber if it is only interested in certain
instances. Treat the NAME as read-only and copy it during the callback if
you need it later.

## Structured Text tests

The [CODESYS headless workflow](.github/workflows/test-codesys.yml) runs on
Windows for pushes and pull requests that touch either PLCopen XML export or
the test suite, and can also be started manually. The runner imports the
complete `CannyIEC.xml` export. If the export already contains the library
version functions, the runner disables their regeneration in a temporary
copy to avoid duplicate definitions.

The runner imports all controller source objects from `RexrothController4X.xml`,
not from the extracted `st/` tree. In the temporary import it omits project
metadata and installed-library references, and binds the exported callback
registry to the CANNY sources imported into the project. Neither original
export is changed.

The simulation runs `SysAge` and `SysTime` against BDS substitutes, covering
unit boundaries, maximum counter values and a return to zero. It also checks
DID read-length dispatch using the exported registry, including filtering,
fall-through, unregistration and output length. The ISOBUS regression checks
DM3 and DM11 notifications, delivery to all observers regardless of their
registration masks, and unregistration. Re-export the controller XML before
testing source changes. The suite does not exercise every imported object or
test on controller hardware.

The workflow also runs Python tests for preservation of exported source
objects and for fixture and test-program discovery. Run these without
CODESYS using `python -m unittest discover -s tests\codesys -p test_runner.py`.

The runner discovers and schedules each `test_*.st` program in
[`tests/codesys`](tests/codesys/), using its declared `PROGRAM` name. Each
program exposes `finished : BOOL` and `failure : STRING`. Leave `failure`
empty on success or set a diagnostic before setting `finished` to `TRUE`.
New test programs do not need to be registered in Python.

The runner also recursively loads every `.st` file in the
[fixtures](tests/codesys/fixtures/) folder. Fixtures can be global
variable lists, functions, function blocks, interfaces, programs or methods.
Name global variable lists by their file name and put methods in a subfolder
named after their owning function block or interface. Separate declarations
from executable code with `(* --- Implementation --- *)`.

To run the same suite locally, install CODESYS V3.5 SP22 Patch 6 with CODESYS
Scripting support, then run from the repository root in PowerShell:

```powershell
.\tests\codesys\run.ps1
```

Set `CODESYS_EXE` and `CODESYS_INSTANCE_PATH` if CODESYS or the scripting
instance is installed outside the default locations.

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
