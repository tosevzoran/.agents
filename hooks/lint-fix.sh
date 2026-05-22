#!/bin/bash
# Run lint:fix after agent code generation, if the project supports it.
[ -f package.json ] && npm run lint:fix || true
