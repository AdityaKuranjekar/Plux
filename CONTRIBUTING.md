# Contributing

Thanks for looking at Plux. The code is under the [Apache License 2.0](LICENSE), and anything you contribute is accepted under the same terms. For a larger change, open an issue first.

## Report a bug or suggest an idea

Open an issue with the matching template. For a bug, the most useful things are what you did, what you expected and what happened. Don't paste API keys or real student details.

## Set up

1. Start the app as in the [quick start](README.md#quick-start).
2. Leave `LLM_API_KEY` empty, or set `LLM_FAKE=1`, to work without spending anything.

[`prototype/README.md`](prototype/README.md) explains how to run the API and database separately.

## Before you send a change

- Run the tests for the part you touched:

  ```sh
  pytest prototype/api/tests                      # API; needs the db service
  pytest experiments/core_loop_final/tests        # learning engine
  python -m evals --quick                         # quick evals; needs the db service
  ```

- If you change a prompt, a threshold or a model setting, include a before and after number. [`evals/README.md`](evals/README.md) lists the suites.
- If a number in the README changes, update [`docs/BENCHMARKS.md`](docs/BENCHMARKS.md) and its source too.

## Rules the design depends on

- The model proposes and code decides. A model reply never sets a grade, a proof or a plan.
- Every model call goes through the model door in `prototype/api/modeldoor`. Nothing else may call outside.
- Finishing something is never evidence of a skill.
- Only synthetic student data goes in the repository.
