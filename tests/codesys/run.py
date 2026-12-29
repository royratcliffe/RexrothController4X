"""Run the counter tests in the CODESYS ScriptEngine via run.ps1."""

import io
import os
import sys


def load_pou(pou, path):
    with io.open(path, encoding="utf-8-sig") as source:
        declaration, marker, implementation = source.read().partition(
            "\n(* --- Implementation --- *)\n"
        )
    if not marker:
        raise ValueError("Missing Structured Text implementation marker: " + path)
    pou.textual_declaration.replace(declaration.strip())
    pou.textual_implementation.replace(implementation.strip())


def add_counter_stubs(app):
    inputs = app.create_gvl("CounterInputs")
    inputs.textual_declaration.replace(
        "VAR_GLOBAL\n    minutes : UDINT;\n    microseconds : ULINT;\nEND_VAR"
    )
    age = app.create_function("bds_sys_getAge", "UDINT")
    age.textual_implementation.replace("bds_sys_getAge := CounterInputs.minutes;")
    uptime = app.create_function("bds_sys_getTime", "ULINT")
    uptime.textual_implementation.replace("bds_sys_getTime := CounterInputs.microseconds;")


def check_counters(app):
    with online.create_online_application(app) as target:
        target.login(OnlineChangeOption.Never, False)
        try:
            target.start()
            for _ in range(100):
                if target.read_value("CounterRegression.finished").upper() == "TRUE":
                    break
                system.delay(100)
            else:
                raise RuntimeError("CounterRegression did not finish in simulation.")

            failures = []
            for block, variable in (("SysAge", "firstAgeFailure"), ("SysTime", "firstTimeFailure")):
                value = target.read_value("CounterRegression." + variable)
                case = int(value.rsplit("#", 1)[-1])
                if case:
                    failures.append("%s failed counter case %d" % (block, case))
            return failures
        finally:
            target.logout()


def run_simulation(result_path):
    fixture_dir = os.path.dirname(os.path.abspath(sys.argv[0]))
    blocks = os.path.join(
        fixture_dir, "..", "..", "st", "rexroth_controller_4x", "function_blocks"
    )
    project = projects.create(os.path.join(os.path.dirname(result_path), "CounterTests.project"))
    try:
        project.add("CounterTestDevice", 4096, "0000 0004", "3.5.22.60")
        device = project.find("CounterTestDevice")[0]
        device.set_simulation_mode(True)
        if not device.get_simulation_mode():
            raise RuntimeError("Refusing to log in: CODESYS simulation mode is not active.")

        app = project.active_application
        add_counter_stubs(app)
        load_pou(app.create_function_block("SysAge"), os.path.join(blocks, "sysage-SysAge.st"))
        load_pou(app.create_function_block("SysTime"), os.path.join(blocks, "systime-SysTime.st"))
        load_pou(
            app.create_program("CounterRegression"),
            os.path.join(fixture_dir, "test_system_counters.st"),
        )

        task = app.create_task_configuration().create_task("CounterTestTask")
        task.kind_of_task = KindOfTask.Cyclic
        task.interval = "t#10ms"
        task.pous.add("CounterRegression")
        return check_counters(app)
    finally:
        project.close()


def main():
    result_path = os.environ["RC4X_TEST_RESULT"]
    failures = run_simulation(result_path)
    with io.open(result_path, "w", encoding="ascii") as result:
        result.write(u"; ".join(failures) if failures else u"OK")


main()
