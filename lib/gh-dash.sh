#!/bin/bash
###############################################################################
# Install or update gh-dash (https://www.gh-dash.dev), the `gh dash` TUI for
# PRs and issues, on macOS and Linux.
#
# It is a gh extension, not a Homebrew formula or apt package, so it needs gh
# (Brewfile on macOS, apt on Linux) and a logged-in gh: extension installs go
# through the GitHub API. On a fresh machine that hasn't run `gh auth login`
# yet this warns and exits 0, so bootstrap carries on; re-run
# `mise run gh-dash` afterwards. Safe to re-run; it upgrades an existing copy.
###############################################################################
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=lib/common.sh
source "$DOTFILES_DIR/lib/common.sh"

if ! command -v gh &>/dev/null; then
    log_warning "gh isn't installed; skipping gh-dash"
    exit 0
fi

if ! gh auth status &>/dev/null; then
    log_warning "gh isn't logged in; run 'gh auth login', then 'mise run gh-dash'"
    exit 0
fi

# Not `gh extension list | grep -q`: grep quits early and pipefail fails on gh.
if [[ "$(gh extension list)" == *dlvhdr/gh-dash* ]]; then
    log_info "Upgrading gh-dash..."
    gh extension upgrade dash
else
    log_info "Installing gh-dash..."
    gh extension install dlvhdr/gh-dash
fi

log_success "gh-dash ready: run 'gh dash'"
