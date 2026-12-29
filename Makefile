develop: setup-git

install-deps:
	uv sync --locked

setup-git: install-deps
	uv run --locked pre-commit install
	git config branch.autosetuprebase always

test: develop lint
	@echo "Running Python tests"
	uv run --locked pytest .
	@echo ""

lint:
	@echo "Linting Python files"
	uv run --locked pre-commit run -a
	@echo ""
