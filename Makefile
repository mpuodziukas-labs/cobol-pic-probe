PYTHON ?= python3

.PHONY: test mutants

# the pytest suite (the COBOL comparison tests skip when cobc is not installed)
test:
	$(PYTHON) -m pytest -q tests

# plants each edit in a scratch copy; exit 0 only if every edit turns its test file red
mutants:
	$(PYTHON) mutants.py
