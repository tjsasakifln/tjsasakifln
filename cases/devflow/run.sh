#!/usr/bin/env bash
set -euo pipefail

export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
export GIT_AUTHOR_DATE=2026-01-01T00:00:00Z GIT_COMMITTER_DATE=2026-01-01T00:00:00Z
export npm_config_ignore_scripts=true

workspace="$(mktemp -d "${TMPDIR:-/tmp}/devflow-portfolio.XXXXXXXX")"
mkdir "$workspace/fixture"
cd "$workspace/fixture"
git init -q -b main
git config user.name 'Portfolio Demo'
git config user.email 'demo@example.invalid'
printf '%s\n' '# Quote demo' > README.md
git add README.md
git commit -qm 'Set up demo'
git switch -qc feature/quote-total

mkdir src
cat > src/total.mjs <<'JS'
export const totalCents = (items) =>
  items.reduce((sum, item) => sum + item.priceCents * item.quantity, 0);
JS
cat > src/total.test.mjs <<'JS'
import test from 'node:test';
import assert from 'node:assert/strict';
import { totalCents } from './total.mjs';

test('adds line items in integer cents', () => {
  const items = [{ priceCents: 1001, quantity: 2 }, { priceCents: 3, quantity: 1 }];
  assert.equal(totalCents(items), 2005);
});
JS

node --test src/total.test.mjs
git add src
git commit -qm 'Add quote totals in cents'

cli=(npm exec --yes --package=@tjsasakinpm/devflow@1.2.0 -- devflow)
"${cli[@]}" review-pr --base main --risk-tolerance moderate --output "$workspace/moderate.md"
"${cli[@]}" review-pr --base main --risk-tolerance strict --output "$workspace/strict.md"

grep -Eq '^## .*Verdict: PASS$' "$workspace/moderate.md"
grep -Eq '^## .*Verdict: FAIL$' "$workspace/strict.md"
grep -Fq 'No active Devflow feature' "$workspace/strict.md"
grep -Fq 'this risk blocks the current verdict' "$workspace/strict.md"
printf '\nVerified both report verdicts. Open %s and %s\n' "$workspace/moderate.md" "$workspace/strict.md"
