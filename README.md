# DiskWright Homebrew Tap

Official Homebrew tap for [DiskWright](https://diskwright.com) — native macOS storage intelligence, zero-sudo Apple Silicon NVMe SSD health, Local AI Model Vault, and AI coding agent control plane.

## Install

```bash
brew install --cask diskwright/tap/diskwright
```

This installs **DiskWright.app** into `/Applications` and links the bundled `diskwright` CLI & local MCP server onto your `PATH`:

```bash
diskwright ssd-health
diskwright agents
diskwright models
diskwright cloud-audit
diskwright explain ~/Library/Developer/Xcode/DerivedData
```

## Upgrade

```bash
brew upgrade --cask diskwright/tap/diskwright
```
