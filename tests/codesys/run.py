"""Assemble and run the Structured Text regression suite in CODESYS.

Run ``tests\\codesys\\run.ps1`` from the repository root. The wrapper starts
CODESYS headlessly and sets ``RC4X_TEST_RESULT`` to a file in a temporary
directory. This script relies on the CODESYS ScriptEngine, not standalone
Python.

The runner imports all source objects from the CannyIEC and RexrothController4X
XML exports. It loads the ST fixtures and test programs without generating ST
and refuses to log in unless the temporary project's device is in simulation
mode.

To add a test, place a ``test_*.st`` file beside this script with one PROGRAM
and an ``(* --- Implementation --- *)`` separator. The runner schedules it
by its declared name. Before setting ``finished : BOOL`` to TRUE, leave
``failure : STRING`` empty on success or set it to a diagnostic on failure.
The result file contains ``OK`` or the named failure messages in UTF-8.
"""

import glob
import io
import os
import re
import sys
import xml.etree.ElementTree as ET

from scriptengine import ConflictResolve, ImportReporter


PLCOPEN_NAMESPACE = "http://www.plcopen.org/xml/tc6_0200"
PLCOPEN = "{" + PLCOPEN_NAMESPACE + "}"


class PlcopenImportReporter(ImportReporter):
    """Report PLCopen import warnings while rejecting partial imports."""

    def __init__(self):
        self.errors = []

    @property
    def aborting(self):
        return bool(self.errors)

    def error(self, message):
        self.errors.append(message)

    def warning(self, message):
        print("PLCopen import: " + message)

    def added(self, obj):
        pass

    def skipped(self, name):
        self.error("Skipped object: " + name)

    def resolve_conflict(self, obj):
        self.error("Duplicate object: " + obj.get_name())
        return ConflictResolve.Skip

    def replaced(self, obj):
        self.error("Replaced object: " + obj.get_name())


def read_st(path):
    with io.open(path, encoding="utf-8-sig") as source:
        return source.read()


def read_st_sections(path):
    """Return declaration text and implementation text, if present."""
    declaration, marker, implementation = read_st(path).partition(
        "\n(* --- Implementation --- *)\n"
    )
    return declaration.strip(), implementation.strip() if marker else None


def set_st(obj, declaration, implementation):
    obj.textual_declaration.replace(declaration)
    if implementation is not None:
        obj.textual_implementation.replace(implementation)


def read_st_pou(path):
    declaration, implementation = read_st_sections(path)
    if implementation is None:
        raise ValueError("Missing Structured Text implementation marker: " + path)
    return declaration, implementation


def st_header(declaration, path):
    """Read the kind, object name and return type needed to create an ST object.

    Use the first declaration line, ignoring comments and pragmas. Global
    variable lists take their name from the file stem. The original source
    text is used when loading the object.
    """
    text = re.sub(r"\(\*.*?\*\)|//[^\n]*|\{[^}]*\}", "", declaration, flags=re.S)
    heading, _, result_type = text.lstrip().partition("\n")[0].partition(":")
    words = heading.split()
    if not words:
        raise ValueError("Missing ST declaration: " + path)
    kind = words.pop(0).upper()
    if kind == "VAR_GLOBAL":
        return kind, os.path.splitext(os.path.basename(path))[0], None

    while words and words[0].upper() in ("PUBLIC", "PRIVATE", "PROTECTED", "INTERNAL",
                                         "FINAL", "ABSTRACT"):
        words.pop(0)
    if not words:
        raise ValueError("Missing ST object name: " + path)
    return kind, words[0], result_type.strip() or None


def load_test_fixtures(app, fixture_dir):
    """Load fixture files recursively before the test programs are scheduled.

    Method files belong in a folder named after their owning function block
    or interface. Load those methods in a second pass so their owners exist.
    Fixture programs are helpers and are not scheduled automatically.
    """
    def report_walk_error(error):
        raise error

    paths = sorted(
        os.path.join(directory, filename)
        for directory, _, files in os.walk(fixture_dir, onerror=report_walk_error)
        for filename in files
        if filename.lower().endswith(".st")
    )
    if not paths:
        raise ValueError("No ST fixtures found in " + fixture_dir)

    create_object = {
        "VAR_GLOBAL": app.create_gvl,
        "FUNCTION_BLOCK": app.create_function_block,
        "INTERFACE": app.create_interface,
        "PROGRAM": app.create_program,
    }
    owners = {}
    methods = []
    for path in paths:
        declaration, implementation = read_st_sections(path)
        kind, name, result_type = st_header(declaration, path)
        if kind == "METHOD":
            methods.append((path, name, result_type, declaration, implementation))
            continue
        if kind == "FUNCTION":
            # The ScriptEngine requires a return type even for a void function.
            obj = app.create_function(name, result_type if result_type is not None else "VOID")
        elif kind in create_object:
            obj = create_object[kind](name)
        else:
            raise ValueError("Unsupported ST fixture declaration %s: %s" % (kind, path))
        set_st(obj, declaration, implementation)
        if kind in ("FUNCTION_BLOCK", "INTERFACE"):
            owners[name.lower()] = obj

    loaded_methods = set()
    for path, name, result_type, declaration, implementation in methods:
        owner_name = os.path.basename(os.path.dirname(path)).lower()
        owner = owners.get(owner_name)
        if owner is None:
            raise ValueError("No owning fixture for method: " + path)
        key = (owner_name, name.lower())
        if key in loaded_methods:
            raise ValueError("Duplicate ST fixture method: " + path)
        matches = owner.find(name)
        method = matches[0] if matches else owner.create_method(name, result_type)
        set_st(method, declaration, implementation)
        loaded_methods.add(key)


def load_test_programs(app, test_dir):
    """Load test_*.st programs from the suite directory in file name order."""
    paths = sorted(path for path in glob.glob(os.path.join(test_dir, "test_*.st"))
                   if os.path.isfile(path))
    if not paths:
        raise ValueError("No test_*.st programs found in " + test_dir)

    programs = []
    for path in paths:
        declaration, implementation = read_st_pou(path)
        kind, name, _ = st_header(declaration, path)
        if kind != "PROGRAM":
            raise ValueError("Expected a PROGRAM declaration in " + path)
        set_st(app.create_program(name), declaration, implementation)
        programs.append(name)
    return programs


def import_plcopen(target, path):
    """Import a PLCopen file or fail with the importer's diagnostics."""
    reporter = PlcopenImportReporter()
    target.import_xml(reporter, path)
    if reporter.errors:
        raise RuntimeError(os.path.basename(path) + " import failed:\n" + "\n".join(reporter.errors))


def import_canny_library(project, source, work_dir):
    """Import the complete PLCopen export at project scope, leaving the source untouched."""
    ns = PLCOPEN
    tree = ET.parse(source)
    root = tree.getroot()
    generate = root.find("/".join(ns + tag for tag in (
        "contentHeader", "addData", "data", "AutogeneratedObjects", "libraryInfoFunctions"
    )))
    version_pous = {"GetLibVersion", "GetLibVersionNumber", "IsLibReleased"}
    exported = {pou.get("name") for pou in root.findall(ns + "types/" + ns + "pous/" + ns + "pou")}
    if generate is not None and generate.text == "true" and version_pous <= exported:
        # The export already contains these POUs; do not generate duplicates on import.
        generate.text = "false"
        ET.register_namespace("", PLCOPEN_NAMESPACE)
        source = os.path.join(work_dir, "CannyIEC.xml")
        tree.write(source, encoding="utf-8", xml_declaration=True)

    import_plcopen(project, source)


def import_controller_sources(app, source, work_dir):
    """Import all controller source objects into the simulation application.

    The application uses BDS fixtures and the CANNY sources already imported
    at project scope, not the installed libraries from the export. Leave the
    original export unchanged.
    """
    ns = PLCOPEN
    tree = ET.parse(source)
    root = tree.getroot()
    header = root.find(ns + "contentHeader")
    extensions = root.find(ns + "addData")
    if header is None or extensions is None:
        raise ValueError("Missing PLCopen sections in " + source)

    # Project Information cannot be imported into an application.
    metadata = header.find(ns + "addData")
    if metadata is not None:
        header.remove(metadata)
    for extension in list(extensions):
        if extension.find(ns + "Libraries") is not None:
            extensions.remove(extension)

    variables = extensions.find(ns + "data/" + ns + "globalVars[@name='Variables']")
    if variables is not None:
        # PLCopen exports the registry type both structurally and as plain ST.
        registry_type = "RegisteredInterfaces"
        qualified_type = "CANNY." + registry_type
        for node in variables.iter():
            if node.tag == ns + "derived" and node.get("name") == qualified_type:
                node.set("name", registry_type)
            if node.tag == "{http://www.w3.org/1999/xhtml}xhtml" and node.text:
                node.text = node.text.replace(qualified_type, registry_type)

    ET.register_namespace("", PLCOPEN_NAMESPACE)
    destination = os.path.join(work_dir, os.path.basename(source))
    tree.write(destination, encoding="utf-8", xml_declaration=True)
    import_plcopen(app, destination)


def check_regressions(app, programs):
    """Start the simulation, wait for each program to finish, and collect diagnostics.

    The ScriptEngine returns IEC literals, so an empty STRING is reported
    as two single quotes. Report a timeout with the names still pending.
    """
    with online.create_online_application(app) as target:
        target.login(OnlineChangeOption.Never, False)
        try:
            target.start()
            pending = set(programs)
            for _ in range(100):
                pending = {name for name in pending
                           if target.read_value(name + ".finished").upper() != "TRUE"}
                if not pending:
                    break
                system.delay(100)
            else:
                raise RuntimeError(
                    "Regression programs did not finish: " + ", ".join(sorted(pending))
                )

            failures = []
            for name in programs:
                variable = name + ".failure"
                value = target.read_value(variable)
                if len(value) < 2 or value[0] != "'" or value[-1] != "'":
                    raise ValueError("Expected a STRING value for %s, got %r" % (variable, value))
                if value != "''":
                    failures.append("%s: %s" % (name, value[1:-1]))
            return failures
        finally:
            target.logout()


def run_simulation(result_path):
    """Build and run the suite in a temporary simulation project, then close it."""
    test_dir = os.path.dirname(os.path.abspath(sys.argv[0]))
    fixture_dir = os.path.join(test_dir, "fixtures")
    repo = os.path.abspath(os.path.join(test_dir, "..", ".."))
    work_dir = os.path.dirname(result_path)
    project = projects.create(os.path.join(work_dir, "RegressionTests.project"))
    try:
        import_canny_library(project, os.path.join(repo, "CannyIEC.xml"), work_dir)
        project.add("TestDevice", 4096, "0000 0004", "3.5.22.60")
        device = project.find("TestDevice")[0]
        device.set_simulation_mode(True)
        if not device.get_simulation_mode():
            raise RuntimeError("Refusing to log in: CODESYS simulation mode is not active.")

        app = project.active_application
        import_controller_sources(app, os.path.join(repo, "RexrothController4X.xml"), work_dir)
        load_test_fixtures(app, fixture_dir)
        programs = load_test_programs(app, test_dir)

        task = app.create_task_configuration().create_task("RegressionTestTask")
        task.kind_of_task = KindOfTask.Cyclic
        task.interval = "t#10ms"
        for name in programs:
            task.pous.add(name)
        return check_regressions(app, programs)
    finally:
        project.close()


def main():
    result_path = os.environ["RC4X_TEST_RESULT"]
    failures = run_simulation(result_path)
    with io.open(result_path, "w", encoding="utf-8") as result:
        result.write(u"; ".join(failures) if failures else u"OK")


if __name__ == "__main__":
    main()
