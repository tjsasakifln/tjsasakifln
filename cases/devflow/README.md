# Devflow · Passing tests are not approval

**Problem.** A pull request can pass a unit test without showing which requirement it satisfies. A reviewer should be able to see that gap before merging.

**My role.** I built Devflow to make code-review decisions traceable when AI agents help implement a change. The CLI compares a branch with its base and reports what changed, what evidence is missing and which findings block the selected review policy.

## Inspect the example

This synthetic branch adds a quote-total function and passes a real Node.js test. It intentionally has no Devflow feature or declared acceptance criteria. The diff is identical in both reviews.

| Review policy | Result |
| --- | --- |
| [Moderate report](moderate.md) | Reports missing scope and review evidence. No blocking finding under this policy. |
| [Strict report](strict.md) | The same missing scope blocks the review. The unit test still passes. |

Reproduce on Linux or macOS with Bash, Git, Node.js 20 or later and npm:

```bash
git clone https://github.com/tjsasakifln/tjsasakifln.git tiago-portfolio
cd tiago-portfolio
bash cases/devflow/run.sh
```

The script creates a separate temporary Git repository and fetches **Devflow 1.2.0** from npm with install scripts disabled. It needs no API key. It runs the test, generates both reports and verifies their verdicts. The Node test is run by the script, independently of what Devflow detects. Read the report rather than treating the CLI exit status alone as a gate.

**Scope.** This demonstrates a configurable pre-review check on a sample diff, not a GitHub branch protection rule or human approval.

[Devflow source](https://github.com/tjsasakifln/devflow) · [npm package](https://www.npmjs.com/package/@tjsasakinpm/devflow) · [Back to profile](../../README.md)
