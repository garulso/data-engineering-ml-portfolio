.PHONY: help sync lint test format kb

help:
	@echo "Targets: sync lint test format kb"

sync:
	uv sync

lint:
	uv run ruff check .

test:
	uv run pytest

format:
	uv run ruff format .

kb:
	@echo "Render KB: pendiente (Quarto, M00.4)"