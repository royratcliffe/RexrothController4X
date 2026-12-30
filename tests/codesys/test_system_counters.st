PROGRAM CounterRegression
VAR CONSTANT
    caseCount : INT := 5;
    minutes : ARRAY [1..caseCount] OF UDINT := [59, 60, 61, 4294967295, 0];
    expectedHours : ARRAY [1..caseCount] OF UDINT := [0, 1, 1, 71582788, 0];
    microseconds : ARRAY [1..caseCount] OF ULINT := [999, 1000, 1001, 18446744073709551615, 0];
    expectedMilliseconds : ARRAY [1..caseCount] OF ULINT := [0, 1, 1, 18446744073709551, 0];
END_VAR
VAR
    age : SysAge;
    uptime : SysTime;
    testCase : INT := 1;
    firstAgeFailure : INT;
    firstTimeFailure : INT;
    failure : STRING;
    finished : BOOL;
END_VAR

(* --- Implementation --- *)
IF NOT finished THEN
    CounterInputs.minutes := minutes[testCase];
    CounterInputs.microseconds := microseconds[testCase];
    age();
    uptime();

    IF age.h_u32 <> expectedHours[testCase] AND firstAgeFailure = 0 THEN
        firstAgeFailure := testCase;
    END_IF;
    IF uptime.ms_u64 <> expectedMilliseconds[testCase] AND firstTimeFailure = 0 THEN
        firstTimeFailure := testCase;
    END_IF;

    IF testCase = caseCount THEN
        IF firstAgeFailure <> 0 THEN
            failure := CONCAT('SysAge failed counter case ', INT_TO_STRING(firstAgeFailure));
        END_IF;
        IF firstTimeFailure <> 0 THEN
            IF failure <> '' THEN
                failure := CONCAT(failure, '; ');
            END_IF;
            failure := CONCAT(failure, CONCAT('SysTime failed counter case ', INT_TO_STRING(firstTimeFailure)));
        END_IF;
        finished := TRUE;
    END_IF;
    testCase := testCase + 1;
END_IF;
