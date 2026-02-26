.PHONY: help ci lint test

help:
	@echo "Available targets:"
	@echo "  make ci    - run base CI checks"
	@echo "  make lint  - run minimal lint checks"
	@echo "  make test  - run minimal test checks"

ci:
	bash scripts/ci.sh

lint:
	bash -n scripts/ci.sh

test:
	@echo "No concrete test framework configured yet."
	@echo "Please add project-specific tests under tests/."
