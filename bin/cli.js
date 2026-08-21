#!/usr/bin/env node
const { execSync } = require('child_process');
const path = require('path');
const fs = require('fs');

const cmd = process.argv[2];
const repoRoot = path.resolve(__dirname, '..');

if (cmd === 'install' || !cmd) {
  const sh = path.join(repoRoot, 'install.sh');
  execSync(`bash "${sh}" ${process.argv.slice(3).join(' ')}`, { stdio: 'inherit' });
} else if (cmd === 'uninstall') {
  const sh = path.join(repoRoot, 'uninstall.sh');
  execSync(`bash "${sh}" ${process.argv.slice(3).join(' ')}`, { stdio: 'inherit' });
} else if (cmd === '--help' || cmd === '-h') {
  console.log(`opencode-swarm — install swarm agents for opencode

Usage:
  npx opencode-swarm install [--global|--project|--dir PATH]
  npx opencode-swarm uninstall [--global|--project]
  curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/install.sh | bash

Docs: https://github.com/morriszdweck/opencode-swarm
`);
} else {
  console.error(`Unknown command: ${cmd}`);
  console.error(`Try: npx opencode-swarm --help`);
  process.exit(1);
}
