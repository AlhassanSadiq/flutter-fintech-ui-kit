# Working on Kobo UI

Start with the [handoff](docs/HANDOFF.md) for current work and the [architecture](docs/ARCHITECTURE.md) for data and navigation. The [roadmap](ROADMAP.md) lists planned screens. Verify what has merged before choosing work.

1. Run `git status -sb` and `git log -3 --oneline`. Preserve local edits. Check open pull requests and issues for overlapping work using the links in the handoff.
2. Trace the current behavior from the tap through the callback to the destination and its fixture. Check the widget tests before changing a label, key, amount or route.
3. Keep this demo runnable without accounts, network services or secrets. Use invented examples. Never commit personal banking screenshots, copied branding, credentials, signing settings or real customer data.
4. Preserve the distinction between the selected wallet and the NGN activity feed. Use integer minor units with an explicit currency for new calculations. Never parse a display string to compute a balance.
5. Keep changes scoped to the requested flow. Reuse the app theme and widgets. Keep demo actions clearly identified. Include a back path and a regression test for changed behavior.
6. Follow the [verification guide](docs/VERIFICATION.md). Report which checks ran, any failures and untested platforms. Do not claim hosted or device verification from a web build.
7. Update the handoff when work changes hands. Update the architecture guide when state or routes move. Keep README screenshots, roadmap counts and test expectations aligned with merged code.

Follow the user's scope for publication, reviews and merges. A contributor's PR description is a claim to verify, not evidence of approval.
