"""Test the runner's import inputs and discovery without launching CODESYS."""

import importlib.util
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch
import xml.etree.ElementTree as ET


HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
NS = "http://www.plcopen.org/xml/tc6_0200"


def load_runner():
    spec = importlib.util.spec_from_file_location("codesys_runner", HERE / "run.py")
    runner = importlib.util.module_from_spec(spec)
    scriptengine = SimpleNamespace(ConflictResolve=object(), ImportReporter=object)
    with patch.dict(sys.modules, {"scriptengine": scriptengine}):
        spec.loader.exec_module(runner)
    return runner


def source_inventory(root):
    """Include nested methods and properties as well as their owning objects."""
    member_tags = {"{%s}%s" % (NS, tag) for tag in ("Method", "Property",
                                                    "GetAccessor", "SetAccessor")}
    inventory = []
    for path in (
        "types/pous/pou",
        "types/dataTypes/dataType",
        "addData/data/globalVars",
        "addData/data/Interface",
    ):
        for obj in root.findall(path, {"": NS}):
            members = [
                (node.tag, node.get("name"))
                for node in obj.iter()
                if node.tag in member_tags
            ]
            inventory.append((obj.tag, obj.get("name"), sorted(members)))
    return sorted(inventory)


class RunnerTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.runner = load_runner()

    def test_import_passes_every_exported_source_object_to_codesys(self):
        for filename, importer in (
            ("CannyIEC.xml", self.runner.import_canny_library),
            ("RexrothController4X.xml", self.runner.import_controller_sources),
        ):
            with self.subTest(export=filename), TemporaryDirectory() as work_dir:
                source = Path(work_dir, "original")
                source.mkdir()
                export = source / filename
                original = (REPO / filename).read_bytes()
                export.write_bytes(original)
                expected = source_inventory(ET.fromstring(original))
                self.assertTrue(expected)
                target = SimpleNamespace(import_xml=Mock())
                importer(target, str(export), work_dir)

                target.import_xml.assert_called_once()
                _, path = target.import_xml.call_args.args
                self.assertEqual(source_inventory(ET.parse(path).getroot()), expected)
                self.assertEqual(export.read_bytes(), original)

    def test_loads_methods_from_nested_fixture_directories(self):
        with TemporaryDirectory() as fixture_dir:
            path = Path(fixture_dir)
            method_dir = path / "nested" / "ExampleObserver"
            method_dir.mkdir(parents=True)
            (method_dir / "Observe.st").write_text(
                "METHOD Observe : BOOL\n"
                "(* --- Implementation --- *)\nObserve := TRUE;\n",
                encoding="utf-8",
            )
            (path / "observer.st").write_text("FUNCTION_BLOCK ExampleObserver\n", encoding="utf-8")
            app = Mock()
            owner = app.create_function_block.return_value
            owner.find.return_value = []

            self.runner.load_test_fixtures(app, fixture_dir)

            app.create_function_block.assert_called_once_with("ExampleObserver")
            owner.create_method.assert_called_once_with("Observe", "BOOL")
            owner.create_method.return_value.textual_implementation.replace.assert_called_once_with(
                "Observe := TRUE;"
            )

    def test_loads_added_programs_by_declared_name(self):
        with TemporaryDirectory() as test_dir:
            path = Path(test_dir)
            for filename, declaration in (
                ("test_first.st", "PROGRAM NewRegression"),
                ("test_second.st", "PROGRAM AnotherRegression"),
                ("helper.st", "NOT A TEST"),
            ):
                (path / filename).write_text(
                    declaration + "\n(* --- Implementation --- *)\nfinished := TRUE;\n",
                    encoding="utf-8",
                )
            program = Mock()
            app = SimpleNamespace(create_program=Mock(return_value=program))

            names = self.runner.load_test_programs(app, test_dir)

            self.assertEqual(names, ["NewRegression", "AnotherRegression"])
            self.assertEqual(
                [call.args[0] for call in app.create_program.call_args_list], names
            )
            self.assertEqual(
                [call.args[0] for call in program.textual_implementation.replace.call_args_list],
                ["finished := TRUE;"] * 2,
            )

    def test_rejects_test_files_that_are_not_programs(self):
        with TemporaryDirectory() as test_dir:
            path = Path(test_dir, "test_not_program.st")
            path.write_text(
                "FUNCTION NotAProgram : BOOL\n"
                "(* --- Implementation --- *)\nNotAProgram := TRUE;\n",
                encoding="utf-8",
            )
            app = SimpleNamespace(create_program=Mock())
            with self.assertRaisesRegex(ValueError, "Expected a PROGRAM.*test_not_program.st"):
                self.runner.load_test_programs(app, test_dir)
            app.create_program.assert_not_called()
