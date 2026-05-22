# Antigravity-Extension-Fixer

A lightweight, dependency-safe Bash script designed to resolve version compatibility issues for legacy VS Code extensions running on Antigravity Linux (IDE v2.x+). 

It automatically updates the `engines.vscode` field in your extensions' `package.json` files to a compliant Semantic Versioning (SemVer) range without using wildcard (`*`) blocks that modern strict runtimes reject.

## The Problem

When running Antigravity IDE 2.x+, many excellent but unmaintained or community-modified extensions fail to load. This happens because their `package.json` specifies a strict caretaker constraint (e.g., `"vscode": "^1.60.0"`), which locks the acceptable host version to `< 2.0.0`. 

Since the environment expects a valid SemVer format, simply stripping the value or replacing it with `*` can crash the extension host assertion parser.

## The Solution

This script traverses your local Antigravity extensions directory, extracts the base version constraint, and expands it to an inclusive greater-than-or-equal-to range (e.g., `>=1.60.0`). This ensures compatibility with both 1.x and 2.x environments while maintaining full SemVer compliance.

## Prerequisites

The script relies on `jq` for robust, schema-safe JSON manipulation to prevent file corruption.

Ensure `jq` is installed on your Linux system:

```bash
# Ubuntu / Debian
sudo apt install jq -y

# Fedora / RHEL
sudo dnf install jq -y

# Arch Linux
sudo pacman -S jq --noconfirm

```

## Usage

1. **Close your IDE** completely before running the script to avoid local cache locks.
2. Download or copy the script below, make it executable, and run it:

```bash
chmod +x fix_extensions.sh
./fix_extensions.sh

```

## How It Works

1. **Scans Target Path:** Inspects `~/.antigravity/extensions/` up to two subdirectories deep.
2. **Filters Schema:** Targets only folders containing a valid `package.json` with an active `engines.vscode` dependency.
3. **Normalizes Version Strings:** Strips breaking operators like `^` or `~` while preserving the structural version components.
4. **Applies SemVer Widening:** Commits the optimized `>=` expression directly to the manifest asset.
5. **Purges Internal Registries:** Deletes `extensions.json` to force the IDE database manager to execute a fresh initialization crawl on relaunch.

## Disclaimer

> [!WARNING]
> This tool performs in-place modifications to your extension configuration files. While it isolates the changes to `engines` blocks, it is highly recommended to back up your `~/.antigravity/extensions` directory before executing the batch job. Use at your own risk.

## License
**MIT License**
