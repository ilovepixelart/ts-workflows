#!/usr/bin/env bash
# Run inside a temporary npm consumer after installing the packed configs and tools.
set -euo pipefail
mkdir -p src
echo '{"extends":"@ilovepixelart/ts-workflows/tsconfig","include":["src"]}' > tsconfig.json
echo '{"extends":["@ilovepixelart/ts-workflows/biome"]}' > biome.json
cat > src/example.ts <<'TS'
// @ts-expect-error Strict null checks should reject null here.
export const invalid: string = null
export const runtime = process.version
TS
node_modules/.bin/tsc --noEmit
node_modules/.bin/biome check src/example.ts
echo 'export const marker = "ready";' > src/format.ts
node_modules/.bin/biome format --write src/format.ts
grep -Fx "export const marker = 'ready'" src/format.ts
