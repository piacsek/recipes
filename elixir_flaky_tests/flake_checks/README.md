# flake_checks

Custom [Credo](https://hexdocs.pm/credo) checks that reject common causes of flaky tests in Elixir
projects: sleeps, wall clock reads that tests cannot freeze, partial clock stubs and similar.

## Use it in a project

Add it as a dependency next to Credo:

```elixir
{:flake_checks, git: "https://github.com/piacsek/recipes.git", sparse: "elixir_flaky_tests/flake_checks", only: [:dev, :test], runtime: false}
```

or, from a local checkout:

```elixir
{:flake_checks, path: "../recipes/elixir_flaky_tests/flake_checks", only: [:dev, :test], runtime: false}
```

Then copy the `extra:` list from [example.credo.exs](example.credo.exs) into the project's
`.credo.exs`, under `checks:`. Each entry already sets the files the check runs on; change the
globs to fit the project.

`FlakeChecks.NoMocks` reads config files. Credo's default top-level `files.included` has no
`config/`, so add `"config/"` to the top-level `files.included` of the project's `.credo.exs` for
this check to see anything:

```elixir
files: %{included: ["lib/", "src/", "test/", "web/", "apps/*/lib/", "apps/*/src/", "apps/*/test/", "apps/*/web/", "config/"]}
```

Checks that refer to project modules (a clock module, its Mox mock, a freeze helper) take params
with `MyApp` defaults. Set them on the check's tuple:

```elixir
{FlakeChecks.RequireFreezeClock, [files: %{included: ["test/**/*.exs"]}, clock_mock: Acme.Clock.Mock]}
```

The project lists each check's params and defaults with:

```bash
mix credo explain FlakeChecks.RequireFreezeClock
```

## Run the tests

```bash
cd elixir_flaky_tests/flake_checks
mix deps.get
mix format --check-formatted
mix compile --warnings-as-errors
mix credo --strict
mix test
```

`test/example_credo_test.exs` fails when a check is missing from `example.credo.exs`, is out of
alphabetical order there, has no file scope or has no test file.
