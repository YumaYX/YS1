# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project

YS1 is a Ruby gem (Ruby >= 3.0) providing a small toolkit of information-processing helpers (IP/CIDR, CSV, dynamic objects, path helpers, core extensions, etc.).

- Source: `lib/ys1/`
- Tests: `test/`
- Code style: RuboCop (`AllCops.NewCops: enable`, `TargetRubyVersion: 3.0`, double quotes)
- API docs: YARD, generated into `_site/`

## Setup

```sh
bundle install
```

## Commands

```sh
bundle exec rake test       # run tests (also clobbers _site and .yardoc)
bundle exec rake rubocop    # lint (bin, lib, test, Rakefile)
bundle exec rake fix        # RuboCop autocorrect
bundle exec rake yard       # build docs into _site/
bundle exec rake yard:stat  # list undocumented objects
bundle exec rake            # default: test + rubocop + yard
```

Run tests directly with `bundle exec ruby test/test_xxx.rb`.
Always run `bundle exec rake test` and `bundle exec rake rubocop` after changes.

## Structure and conventions

- `lib/ys1.rb` autoloads every `lib/ys1/**/*.rb` via `Dir.glob`, so new files under `lib/ys1/` are picked up automatically; no manual `require` needed there.
- Files start with `# frozen_string_literal: true`.
- Public API lives under `module YS1` (nested modules/classes such as `YS1::IP`).
- Follow the existing style: `class << self` for module-level helpers, guard clauses, no `rubocop:disable` unless unavoidable.
- Add YARD comments (`@param`, `@return`, `@raise`, `@example`) to public methods.
- Previous refactors removed redundant code and `rubocop:disable` comments; keep methods small and extract helpers.

## Tests

- Use Minitest. Every test file starts with `# frozen_string_literal: true` and `require_relative "helper"`.
- Naming: `test/test_<feature>.rb`, class `TestYS1<Feature> < Minitest::Test`, methods `test_<behavior>`.
- Follow the pattern in `test/test_ip.rb`: small focused assertions per behavior.
- To scaffold a module and test, run `ruby bin/addmod` (edit it to change the generated name) — it only writes files that do not already exist.

## CI

- Branch `workshop` is the integration branch; successful Test runs auto-merge into `master`.
- RuboCop runs first (`Run RuboCop`), then tests run on Linux Ruby 3.0–4.0 (`Test`) and Windows Ruby 4.0 (`Test x`).
- Docs deploy to GitHub Pages from `_site/`.

## Notes

- Do not commit unless explicitly asked.
- `rake test` deletes `_site/` and `.yardoc/` via `CLOBBER`; avoid relying on them persisting.
