# CI/CD

Pushing to `workshop` starts the pipeline. Pull requests do not trigger CI.

## Pipeline

1. **Run RuboCop** (`.github/workflows/lint.yml`)
   - Trigger: push to `workshop`, manual dispatch, monthly schedule
   - Runs `bundle exec rake rubocop` on Ruby 4.0
2. **Test** (`.github/workflows/test.yml`)
   - Trigger: completion of **Run RuboCop** (runs even if lint fails)
   - Runs `bundle exec rake test` on Linux with Ruby 3.0–4.0
3. **Test x** (`.github/workflows/test-x.yml`)
   - Trigger: completion of **Run RuboCop** (runs even if lint fails)
   - Runs `bundle exec rake test` on Windows with Ruby 4.0
4. **merge-push** (`.github/workflows/auto-merge.yml`)
   - Trigger: successful **Test** on `workshop`
   - Merges `workshop` into `master` (`--no-ff`) and pushes; skips if `workshop` moved
5. **Deploy Pages** (`.github/workflows/gh-pages.yml`)
   - Trigger: completion of **merge-push**, or manual dispatch
   - Builds docs with `bundle exec rake` and deploys `_site/` to GitHub Pages

## Notes

- **Test** and **Test x** start when **Run RuboCop** completes, regardless of its result.
- **merge-push** waits only for **Test** (Linux); it does not wait for **Test x** (Windows).
- **Deploy Pages** runs when **merge-push** completes, regardless of its result.
- Tests check out the commit that triggered the run (`workflow_run.head_sha`).
