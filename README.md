# AlphaReview paper template

> **Not usable yet.** The self-check depends on the [gate](https://github.com/AlphaReview-Org/gate) image, which has not been published. Until it is, the self-check workflow in this repository fails.

A complete, minimal submission: a TeX paper, one Lean theorem, one Z3 check, the
manifest and the self-check workflow. Copy it, replace the content, keep the shape.

| File | Purpose |
|------|---------|
| `alphareview.toml` | The manifest: title, categories, authors, AI disclosure, and the claims ledger. |
| `abstract.md` | The abstract shown on the site. Plain text with TeX math. |
| `main.tex` | The paper. |
| `lean/` | A Lean 4 project with a `lakefile.toml` (a `lakefile.lean` is not accepted). |
| `z3/` | SMT-LIB files. Each `(check-sat)` must give the answer in `expect`. |
| `.github/workflows/alphareview.yml` | The self-check. It must be green on the commit you submit. |

## The claims ledger

List every theorem, lemma and proposition of the paper under `[[claims]]`, with what
backs it. A claim marked `informal` is allowed and is shown publicly as not
machine-checked. A claim marked `lean`, `coq` or `z3` must name the artifact that proves
it. Reviewers compare the checked statement with the statement in the paper.

## What the check does

1. Runs your `[build] command`. It must succeed.
2. Starts again from a clean copy and, with its own commands: builds the Lean project,
   replays it through the Lean kernel, reads the axioms each claimed theorem depends on,
   runs each Z3 file, and compiles the paper without shell escape.

A proof passes only if it depends on nothing beyond `propext`, `Classical.choice` and
`Quot.sound`. A `sorry` anywhere under a claimed theorem fails it.

## Reproduce locally

```
builder run --src . --sha "$(git rev-parse HEAD)" --no-sandbox
```

## Submit

1. Make the repository public.
2. Put your GitHub username in `alphareview.toml` under `[[authors]]` (`github = "..."`).
   This is how AlphaReview knows the repository is yours to submit.
3. Wait for a green self-check on the commit.
4. Sign in at alphareview.org with GitHub, open Submit, and enter the repository and the
   branch or tag.

There is nothing to install.
