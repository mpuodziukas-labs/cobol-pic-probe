#!/bin/bash
# Planted-failure demo for the README first screen: runs on a scratch copy or a temp file,
# never edits the tree. Expected exit code: 1.
s=$(mktemp -d "${TMPDIR:-/tmp}/it.XXXXXX") && cp -R . "$s/w" && cd "$s/w" && python3 -c "p='cobol_semantics.py';t=open(p).read();o='rounding=ROUND_DOWN';assert t.count(o)==1;open(p,'w').write(t.replace(o,'rounding=\"ROUND_HALF_UP\"'))" && python3 -m pytest -q --tb=no -p no:cacheprovider tests/test_redteam.py -k signed_field
