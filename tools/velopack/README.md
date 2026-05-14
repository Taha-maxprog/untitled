Velopack Release Manager (scaffold)

This folder contains a scaffold for the Velopack-based release manager for Prompt Pocket.

Features (scaffolded):
- Change app version
- Run Flutter build commands for desktop targets
- Package artifacts into a zip installer
- Placeholder for GitHub upload (manual token required)

Usage:
- This is a scaffolded CLI implemented in Dart. Run it from the project root or this folder.

Example commands:

```bash
# run the release manager script
dart run release_manager.dart --build windows --version 0.1.0
```

Notes:
- Actual installer generation and GitHub upload steps require additional tooling and tokens.
- This scaffold provides a starting point and a UI in the main app to trigger scripts.
