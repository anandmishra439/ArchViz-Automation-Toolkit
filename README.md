# ArchViz Automation Toolkit

A practical, open-source collection of lightweight MAXScript utilities for architectural visualization artists using Autodesk 3ds Max.

The toolkit focuses on repetitive scene-preparation tasks: naming, scene inspection, camera setup checks, cleanup previews, and render-readiness reporting.

> **Status:** Initial public release — v0.1.0  
> **Compatibility target:** Autodesk 3ds Max 2024 and newer  
> **Renderer:** Renderer-agnostic core. Corona-specific helpers may be added as optional modules.

## Included tools

| Tool | File | What it does |
|---|---|---|
| Scene Report | `scripts/scene_report.ms` | Creates a readable report of scene objects, cameras, lights, hidden/frozen objects, and renderer information. |
| Batch Rename | `scripts/batch_rename.ms` | Renames selected objects with a prefix and sequential numbering. Includes a preview and undo support. |
| Camera Checker | `scripts/camera_checker.ms` | Lists cameras and reports basic camera status and output resolution. |
| Cleanup Preview | `scripts/cleanup_preview.ms` | Identifies empty groups, hidden objects, and unused scene nodes without deleting anything. |

## Installation

1. Download or clone this repository.
2. Open Autodesk 3ds Max.
3. Choose **Scripting → Run Script**.
4. Browse to a `.ms` file in the `scripts` folder and run it.
5. Read the tool's on-screen instructions before applying changes.

You can also drag a `.ms` file into the 3ds Max viewport.

## Safety

- The cleanup utility is report-only. It does not delete scene content.
- The batch renamer operates only on the current selection.
- Save a separate copy of your scene before running scripts on production files.
- Test tools on a sample scene before using them in a client project.

## Project structure

```text
ArchViz-Automation-Toolkit/
├── README.md
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── .gitignore
├── scripts/
│   ├── scene_report.ms
│   ├── batch_rename.ms
│   ├── camera_checker.ms
│   └── cleanup_preview.ms
├── docs/
│   ├── roadmap.md
│   └── testing.md
└── screenshots/
    └── .gitkeep
```

## Roadmap

See [`docs/roadmap.md`](docs/roadmap.md). Planned additions include batch render submission helpers, material auditing, asset path checks, and optional Corona Renderer utilities.

## Contributions

Bug reports, tested improvements, documentation fixes, and new utilities are welcome. Read [`CONTRIBUTING.md`](CONTRIBUTING.md) before submitting changes.

## Disclaimer

This is an independent community project and is not affiliated with, endorsed by, or sponsored by Autodesk or Chaos. Autodesk 3ds Max and Corona Renderer are trademarks of their respective owners.
