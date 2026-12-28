"""sources.py <pack> <Cribl version>: checks that every Source delivered, and that each event took the right Route.

Prints counts only, never events.
"""
import collections
import json
import os
import pathlib
import platform
import re
import sys

pack, version = pathlib.Path(sys.argv[1]), sys.argv[2]
inputs, variables, route = (json.loads((pack / f"{name}.json").read_text()) for name in ("inputs", "vars", "route"))
pack_id = json.loads((pack / "package.json").read_text())["name"]


def resolve(expression):
    """Replaces C.vars.<name> with the variable's value."""
    return re.sub(r"C\.vars\.(\w+)", lambda match: str(variables[match[1]]["value"]), str(expression))


events = collections.defaultdict(list)
for folder in ("/tmp/events", "/tmp/staging"):
    for path in pathlib.Path(folder).rglob("*"):
        for line in path.read_text(errors="replace").splitlines() if path.is_file() else ():
            try:
                event = json.loads(line)
            except ValueError:
                continue  # Cribl may stop in the middle of a line.
            if event.get("seen_input"):
                events[event["seen_input"].split(":", 1)[1]].append(event)

rows, failures = [], []
for name, source in inputs["inputs"].items():
    got = events[f"{pack_id}.{name}"]
    fields = {field["name"]: resolve(field["value"]) for field in source.get("metadata", [])}
    pipelines = [r["pipeline"] for r in route["routes"] if any(value in resolve(r["filter"]) for value in fields.values())]
    problems = set()
    if not got:
        problems.add("no events")
    if len(pipelines) != 1:
        problems.add(f"{len(pipelines)} Routes match")
    for event in got:
        if pipelines and pipelines[0] not in event.get("cribl_pipe", []):
            problems.add("wrong Pipeline")
        if repr(event.get("seen_packsource")) != fields.get("__packsource"):
            problems.add("wrong __packsource")
        if "vct_enable_splunk_fields" in variables:
            if not event.get("index"):
                problems.add("no index")
            if event.get("sourcetype") != event.get("datatype"):
                problems.add("sourcetype differs from the datatype")
    rows.append(f"| `{name}` | {len(got)} | {', '.join(pipelines)} | {', '.join(sorted(problems)) or 'Passed'} |")
    failures += problems

report = f"### Real events, macOS {platform.mac_ver()[0]} {platform.machine()}, Cribl Edge {version}\n\n"
report += "| Source | Events | Pipeline | Result |\n| --- | --- | --- | --- |\n" + "\n".join(rows) + "\n"
print(report)
if summary := os.environ.get("GITHUB_STEP_SUMMARY"):
    with open(summary, "a", encoding="utf-8") as file:
        file.write(report)
sys.exit(bool(failures))
