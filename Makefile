.DEFAULT_GOAL := help

.PHONY: help setup lint generate test server client check clean

help:
	@printf "Available targets:\n"
	@printf "  setup     Install Python dependencies with uv\n"
	@printf "  lint      Run Buf lint\n"
	@printf "  generate  Generate Python stubs from protobuf\n"
	@printf "  test      Generate stubs and run pytest\n"
	@printf "  server    Start the gRPC demo server\n"
	@printf "  client    Run the gRPC demo client\n"
	@printf "  check     Run lint + tests\n"
	@printf "  clean     Remove local caches and tool downloads\n"

setup:
	uv sync

lint:
	./scripts/bufw.sh lint

generate:
	./scripts/bufw.sh generate

test: setup generate
	uv run -- pytest

server: setup generate
	uv run -- python -m grpc_api_buf_example.server

client: setup generate
	uv run -- python -m grpc_api_buf_example.client

check: lint test

clean:
	rm -rf .pytest_cache .tools
	find . -type d -name '__pycache__' -prune -exec rm -rf {} +
