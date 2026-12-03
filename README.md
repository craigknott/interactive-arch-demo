<img src="assets/icon.svg" width="64" height="64" alt="">

# interactive-arch-demo

A demonstration set of interactive C4 architecture models, built with the `c4-architecture` agent skill. Each model is a
JSON file. The skill's builder turns it into one self-contained HTML page that drills from system context to
containers to components and plays request flows step by step.

| Model | What it is | Page | Model |
|---|---|---|---|
| C4 Architecture skill | Evidence-backed: every box and line cites a file and line in the skill's own source at commit `1595e98` | [architecture.html](docs/architecture/c4-skill/architecture.html) | [c4-model.json](docs/architecture/c4-skill/c4-model.json) |
| Acme Courier platform | Illustrative, fictional: mobile app, Kafka, outbox, background route planning, live tracking | [architecture.html](docs/architecture/courier/architecture.html) | [c4-model.json](docs/architecture/courier/c4-model.json) |
| Acme Support Copilot | Illustrative, fictional: two internal systems, retrieval-augmented answers, indexing, handoff to people | [architecture.html](docs/architecture/support-copilot/architecture.html) | [c4-model.json](docs/architecture/support-copilot/c4-model.json) |

Open a page from disk in any modern browser. It makes no network requests. Double-click a stacked box to open it,
press Esc to go back up, and pick a flow to step through it on the diagram or as a sequence diagram.

## Rebuild

The JSON models are the source. Do not edit the generated HTML.

| Command | Effect |
|---|---|
| `scripts/build-models.sh` | Validates each `docs/architecture/*/c4-model.json` and writes its `architecture.html` |
| `scripts/build-models.sh --check` | Validates only |

The script runs the skill from `~/.agents/skills/c4-architecture`. Set `C4_SKILL_DIR` to use another copy. It needs
Node.js 18 or later.
