"""samples.py <folder> <Cribl version>: checks what each Pipeline made of its sample events."""
import json
import os
import pathlib
import sys

work, version = pathlib.Path(sys.argv[1]), sys.argv[2]
rows, failures = [], []
for option in ("false", "true"):
    pack = work / option / "pack"
    pipelines = {p.parent.name for p in pack.glob("pipelines/*/conf.yml")}
    samples = {p.stem for p in pack.glob("data/samples/*.json")}
    problems = [(p, "no sample file") for p in sorted(pipelines - samples)]
    splunk = "vct_enable_splunk_fields" in json.loads((pack / "vars.json").read_text())
    for name in sorted(samples):
        lines = [json.loads(line) for line in (work / option / "out" / name).read_text().splitlines() if line.startswith("{")]
        logs = [line for line in lines if "cid" in line and "channel" in line]
        events = [line for line in lines if line not in logs]
        # Without this check, a Pipeline that Cribl did not find would pass, because it returns every event unchanged.
        if not any("finished loading" in log.get("message", "") and log.get("count") for log in logs):
            problems.append((name, "the Pipeline did not run"))
        problems += [(name, log["message"]) for log in logs if log["level"] == "error"]
        if not events:
            problems.append((name, "no event came out"))
        if splunk and option == "true":
            if not all(event.get("index") for event in events):
                problems.append((name, "an event has no index"))
            if any(event.get("sourcetype") != event.get("datatype") for event in events):
                problems.append((name, "a sourcetype differs from the datatype"))
        count = len(json.loads((pack / f"data/samples/{name}.json").read_text()))
        rows.append(f"| `{name}` | {'on' if option == 'true' else 'off'} | {count} | {len(events)} |")
    failures += [f"{name}, options {'on' if option == 'true' else 'off'}: {text}" for name, text in problems]

report = f"### Sample events, Cribl {version}\n\n| Pipeline | Options | Events in | Events out |\n| --- | --- | --- | --- |\n"
report += "\n".join(rows) + "\n\n" + ("\n".join(f"- Failed: {f}" for f in failures) or "All checks passed.") + "\n"
print(report)
if summary := os.environ.get("GITHUB_STEP_SUMMARY"):
    with open(summary, "a", encoding="utf-8") as file:
        file.write(report)
sys.exit(bool(failures))
