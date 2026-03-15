# ts-workflows

Shared configs and reusable GitHub Actions workflows for ilovepixelart projects.

## Install

```bash
npm install -D @ilovepixelart/ts-workflows
```

## Shared Configs

### TypeScript

```json
{
  "extends": "@ilovepixelart/ts-workflows/tsconfig",
  "include": ["src"]
}
```

### Biome

```json
{
  "$schema": "https://biomejs.dev/schemas/2.4.7/schema.json",
  "extends": ["@ilovepixelart/ts-workflows/biome"]
}
```

## Reusable Workflows

### PR Check

```yaml
on:
  push:
    branches: [main, feature*]
  pull_request:
    types: [opened, synchronize, reopened]

jobs:
  pr-check:
    uses: ilovepixelart/ts-workflows/.github/workflows/pr-check.yaml@main
    with:
      sonar-project-key: ilovepixelart_my-project
      sonar-project-name: my-project
    secrets:
      SONAR_TOKEN: ${{ secrets.SONAR_TOKEN }}
```

With peer dependency matrix:

```yaml
jobs:
  pr-check:
    uses: ilovepixelart/ts-workflows/.github/workflows/pr-check.yaml@main
    with:
      sonar-project-key: ilovepixelart_my-project
      sonar-project-name: my-project
      install-peers: '["mongoose@6.12.2", "mongoose@7.6.4", "mongoose@latest"]'
    secrets:
      SONAR_TOKEN: ${{ secrets.SONAR_TOKEN }}
```

### Publish

```yaml
on:
  release:
    types: [published]

jobs:
  publish:
    uses: ilovepixelart/ts-workflows/.github/workflows/publish.yaml@main
```

### Changelog

```yaml
on:
  release:
    types: [published]

jobs:
  changelog:
    uses: ilovepixelart/ts-workflows/.github/workflows/changelog.yaml@main
```

## License

MIT
