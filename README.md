# bump-bot

Agents that review and merge Dependabot updates on their own, and contain a bad version when one gets through.

bump-bot is a [Zero Dot Force](https://github.com/zero-dot-force) tool. Nothing is built yet. The design is in [unbound-force/unbound-force#1237](https://github.com/unbound-force/unbound-force/issues/1237):

- **Reviewer** reads the published package, not the release notes, and checks the change against how the repo uses it.
- **Fixer** opens upgrade PRs for majors and fix PRs when an update breaks something.
- **Merge gate** is a deterministic reusable workflow, no LLM in it. It turns on auto-merge only after the risk tier's cooldown, an approval from the bump-bot App on the head SHA, passing checks, and with the circuit breaker off.
- **Watcher, responder and postmortem** find a bad version after it merges, revert and contain it, and turn the miss into a fixture.
- **Red team** keeps adding adversarial fixtures and runs game days.

## License

[Apache 2.0](LICENSE)
