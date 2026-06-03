# grpc-api-buf-example

Hello-world scoped gRPC API in Python using Buf.

## What this repo contains

- A versioned protobuf contract at `proto/bufexample/hello/v1/hello.proto`
- Buf config for linting and Python code generation
- A tiny Python gRPC server and client
- Generated Python stubs under `src/bufexample/hello/v1/`
- A round-trip pytest smoke test
- A repo-local `scripts/bufw.sh` helper that downloads a pinned Buf binary into `.tools/`
- A `Makefile` for common local workflows
- A GitHub Actions CI workflow that validates lint, generation drift, and tests

## API

The service is intentionally minimal:

- package: `bufexample.hello.v1`
- service: `HelloService`
- rpc: `SayHello`

Request:

- `name` — the name to greet

Response:

- `message` — the rendered greeting

## Prerequisites

- Python 3.9+
- `uv`
- network access the first time `scripts/bufw.sh` downloads Buf

## Common commands

```bash
make setup
make lint
make generate
make test
make check
```

## Run the demo

Start the server:

```bash
make server
```

In another shell, call the client:

```bash
make client
```

Expected output:

```text
Hello, world!
```

## CI

GitHub Actions runs:

- `uv sync --frozen`
- `buf lint`
- `buf generate`
- `git diff --exit-code`
- `uv run -- pytest`

The generated Python files are expected to stay committed and in sync with the protobuf source.
