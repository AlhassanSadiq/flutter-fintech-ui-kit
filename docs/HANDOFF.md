# Continue work on Kobo UI

**Baseline** · 12 December 2026 · [app commit cda9494](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/commit/cda9494) · package `kobo_ui` · version `0.1.0+1`

Kobo UI is an MIT-licensed Flutter example app for prototyping Nigerian wallet interfaces. The product goal is a reusable set of connected flows that contributors can run with no credentials. Three of the [40 planned destinations](../ROADMAP.md) are in the baseline. Only count a screen after its route, return path, tests and documentation land.

## First five minutes

1. Follow [Run the demo](../README.md#run-the-demo) from a fresh clone. For an existing checkout, inspect the branch and working tree first.
2. Open **Wallets**, select USD, then open **Insights**. Notice the dashboard balance changes while totals remain in NGN. Choose **Activity → Incoming → Tomi Cole** and return. Try **Send** to see exactly where the prototype stops.
3. Read [Architecture and design](ARCHITECTURE.md) and run the [local checks](VERIFICATION.md). If the app differs from this snapshot, trust the checked-out code and record the difference.

## Coordinate before coding

Check [open PRs](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/pulls) and [issues](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/issues). The following commands are optional for maintainers using GitHub CLI against the upstream repository.

```sh
git status -sb
git log -3 --oneline
gh pr list -R AlhassanSadiq/flutter-fintech-ui-kit
gh issue list -R AlhassanSadiq/flutter-fintech-ui-kit
gh pr view 5 -R AlhassanSadiq/flutter-fintech-ui-kit --json state,mergeable,files
```

### Review queue at handoff

| Work | Observed status | Next decision |
| --- | --- | --- |
| [PR 4](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/pull/4) for [issue 3](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/issues/3) | Merged | Outgoing filtering, receipt back navigation and reset to All now have regression coverage. |
| [PR 5](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/pull/5) for [issue 1](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/issues/1) | Changes requested on 03efd26 | The submitted Home calls removed BalanceCard and visible symbols. See the [review](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/pull/5#pullrequestreview-6309926085). Check how the proposed route relates to the current Send action. Review the proposed Frame extraction, lint configuration and dependency lock changes individually. |
| [Issue 2](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/issues/2) | Open, no linked implementation found in the open PR list | A separate task for a fictional receipt reference, accessible copy control, feedback and test. Coordinate edits to Entry with PR 5. |

PR 5 remains outside the baseline. Verify the diff and tests independently. [Flutter CI](../.github/workflows/flutter.yml) runs on pushes to main and pull requests targeting main.

## Next milestone · simulated bank transfers

**Suggested approach, pending review.** Start from the beneficiary work above. Keep the first transfer journey NGN-only and make any currency restriction visible. Existing USD and GBP wallets can retain previews. The following design decisions are proposals.

| Screen | Behavior and acceptance check |
| --- | --- |
| 04 Saved beneficiaries | Open from Send. Search fictional names, handle no matches and clear the query. Back returns to the same wallet. |
| 05 Bank selection | New recipient opens a searchable list of invented banks. Choosing one advances to recipient details. |
| 06 Recipient details | Show a masked, fictional identifier. Use local fixtures to simulate a match or an error. Saved recipients can skip 05 and 06. |
| 07 Amount | Accept a positive amount with at most two decimal places. Validate against a numeric demo balance. Cover zero, malformed, exact balance and over-limit cases. |
| 08 Review | Show recipient, source wallet, amount, any mock fee and total. Back retains edits. Prevent repeated confirmation. |
| 09 Result | Display simulated success or failure. Support retry and return home without duplicating the route stack. Keep demo labeling visible. |

Prefer a small draft object owned by the transfer flow. Carry a wallet code, recipient ID and integer amount in kobo. Introduce numeric balances before amount validation. Decide explicitly whether a simulated result changes in-memory history. The current history is constant and receipts always say Completed.

A useful first patch after coordination is a navigation test from Send to the beneficiary list and back. Keep unrelated visual redesigns and dependency upgrades separate.

## Leaving a handoff

Record the new baseline commit, routes that actually work, open decisions, related PRs, exact checks performed and what remains unverified. Use the [contribution guide](../CONTRIBUTING.md) for review expectations. The maintainer decides what merges.
