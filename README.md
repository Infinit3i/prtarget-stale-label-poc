# prtarget-stale-label-poc

Standalone, self-contained reproduction of a **stale `pull_request_target` label grant**, built at
the request of a HackerOne triager as supporting material for a report filed against the Kubernetes
program.

**This repository targets nothing and nobody.** It contains no code from any third party, contacts
no external service, and holds no real credential. The only "secret" is a repository secret named
`DEMO_DUMMY_SECRET` whose value is a fixed, published, meaningless string — see
[`REPRO.md`](REPRO.md), which lists its value and its SHA-256 so anyone can verify the run logs.

## What is being reproduced

A workflow that:

1. triggers on `pull_request_target: types: [labeled]`,
2. gates solely on a label being **present** (`contains(github.event.pull_request.labels.*.name, 'ok-to-extra-test')`),
3. checks out `github.event.pull_request.head.sha` — the pull request author's own commit,
4. and executes content from that checkout **after** the job holds a credential.

Nothing removes the label when new commits arrive, and the guard never compares the commit a
reviewer approved against the commit it checks out. So one approval of one commit authorises every
later commit on that branch, and any subsequent label event — including one applied by a bot for an
unrelated reason — re-runs the job against code no reviewer has seen.

See [`REPRO.md`](REPRO.md) for the three-phase demonstration, the run URLs, and the exact mapping
between each step here and the corresponding step in the workflow the report is about.
