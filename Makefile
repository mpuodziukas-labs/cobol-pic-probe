PYTHON ?= python3

.PHONY: test mutants regen check

# RESULTS_CMD prints the README loss-attribution block from the probe's own output
RESULTS_CMD ?= $(PYTHON) report.py

# the pytest suite (the COBOL comparison tests skip when cobc is not installed)
test:
	$(PYTHON) -m pytest -q tests

# plants each edit in a scratch copy; exit 0 only if every edit turns its test file red
mutants:
	$(PYTHON) mutants.py

# rewrite the README loss-attribution block from the repo's own code and data
regen:
	$(PYTHON) tools/regen_table.py --cmd "$(RESULTS_CMD)"

# exit 1 if the README loss-attribution block differs from what report.py prints
check:
	$(PYTHON) tools/regen_table.py --check --cmd "$(RESULTS_CMD)"

.PHONY: selftest
selftest: mutants  ## planted-bug run: every planted bug must be caught
