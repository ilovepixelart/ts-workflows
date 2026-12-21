# ts-workflows

Shared configs and reusable GitHub Actions workflows for ilovepixelart projects.

## Install

The v1.0.0 configs are available from the GitHub release tag. Run these commands from a project with TypeScript, @types/node and Biome installed. Keep the tarball in the project so that other developers and CI can install the locked dependency. Reusable GitHub Actions workflows do not require this package.

```bash
git clone --depth 1 --branch v1.0.0 https://github.com/ilovepixelart/ts-workflows.git ../ts-workflows-v1
npm pack --ignore-scripts ../ts-workflows-v1
npm install -D --ignore-scripts ./ilovepixelart-ts-workflows-1.0.0.tgz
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

Configure npm trusted publishing for the calling release workflow. Run this workflow only for trusted releases.

```yaml
on:
  release:
    types: [published]

permissions:
  contents: read
  id-token: write

jobs:
  publish:
    uses: ilovepixelart/ts-workflows/.github/workflows/publish.yaml@main
```

### Changelog

```yaml
on:
  release:
    types: [published]

permissions:
  contents: write

jobs:
  changelog:
    uses: ilovepixelart/ts-workflows/.github/workflows/changelog.yaml@main
```

## License

MIT
