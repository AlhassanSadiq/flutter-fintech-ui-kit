# Contributing to Kobo UI

Read the [handoff](docs/HANDOFF.md) and [architecture guide](docs/ARCHITECTURE.md) before extending a flow. Start with the [setup instructions](README.md#run-the-demo). Browse [open issues](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/issues) and check for an existing pull request before starting. Comment with the approach you plan to take so others can coordinate. For a new screen, discuss the route and data model first.

1. Fork the project and create a branch from main.
2. Keep changes focused on one issue. Reuse the theme and existing widgets. Use only invented names and amounts. Leave client code, real account data, proprietary designs, keys and provider integrations out of submissions.
3. Add a widget test for changed behavior. For UI changes, check both themes at 320 and 390 logical pixels, including enlarged text.
4. Run the checks below, then open a pull request linking your issue. Include screenshots for visual changes, the checks you ran and any limitations.

```sh
flutter pub get --enforce-lockfile
dart format lib test
flutter analyze --no-pub
flutter test --no-pub -r expanded
```

The [Flutter quality check](.github/workflows/flutter.yml) uses Flutter 3.44.8 and checks formatting without rewriting files. Commit any formatting fixes. Use the [verification guide](docs/VERIFICATION.md) for expected results and the release build. Update affected guides and screenshots when changing behavior.

The maintainer reviews behavior, visual consistency and test coverage before merging. Small documentation fixes and reproducible bug reports are welcome. Contributions are released under the repository’s MIT license.
