cask_args appdir: '/Applications'

###############################################################################
# Install profile
#
# "minimal" (default) omits heavy toolchains that only earn their disk on a
# machine with room to spare. "full" installs everything.
#
# NOTE: Homebrew scrubs the environment before evaluating this file — only
# HOMEBREW_-prefixed vars survive. A plain DOTFILES_PROFILE is silently
# dropped and you get "minimal" with no error, so keep the prefix.
#
#   brew bundle install                                   # minimal
#   HOMEBREW_DOTFILES_PROFILE=full brew bundle install    # everything
###############################################################################
PROFILE = ENV.fetch("HOMEBREW_DOTFILES_PROFILE", "minimal")
full = PROFILE == "full"

tap "atlassian/homebrew-acli"
tap "aws/tap"
tap "d12frosted/emacs-plus"  # needs `brew trust` (bootstrap.sh does it)
tap "derailed/k9s"
tap "kenn-io/tap"
tap "oven-sh/bun"
tap "pulumi/tap"
tap "stripe/stripe-cli"

brew "acli"
brew "antidote"
brew 'postgresql@17', link: true
brew "aws-iam-authenticator"
brew "awscli"
brew "biome"
brew "btop"
brew "cocoapods"
brew "codex-acp"    # ACP adapter so agent-shell (Doom) can drive Codex
brew "opencode"     # coding agent; `opencode acp` serves agent-shell directly
brew "hermes-agent" if full  # Nous Research's general agent; pulls in Python and node
brew "dotnet"
brew "eksctl"
brew "erlang" if full      # erlang+elixir: mac-mini only
brew "elixir" if full
brew "elixir-ls" if full   # language server for Emacs/nvim
brew "fastlane"
brew "xcodegen"     # was installed but undeclared
brew "ffmpeg"
brew "fzf"
brew "fzy"
brew "helm"
brew "helmfile"     # was installed but undeclared
brew "temporal"

# Modern CLI tools
brew "atuin"        # magical shell history with SQLite backend + sync
brew "bat"          # cat with syntax highlighting
brew "direnv"       # per-directory env vars
brew "doppler"      # secrets manager CLI (moved from dopplerhq/cli tap to core)
brew "sops"         # encrypted secrets files (age/PGP/KMS)
brew "eza"          # modern ls replacement
brew "fd"           # fast, ergonomic find
brew "coreutils"    # GNU ls (gls) for Doom's dired
brew "git-delta"    # better git diff viewer
brew "difftastic"   # structural diff (git dft) — understands syntax, not just lines
brew "lazygit"      # TUI for git
brew "mailpit"      # local SMTP + web UI for captured mail
brew "mas"          # Mac App Store CLI
brew "mole"         # `mo clean` — cache/junk cleaner (whitelist lives in dotfiles/mole/)
brew "ripgrep"      # fast grep (rg)
brew "sesh"         # tmux session switcher (prefix + T)
brew "zoxide"       # smart cd
brew "watchexec"    # re-run a command when files change
brew "hyperfine"    # command benchmarking (e.g. shell startup)
brew "sd"           # find-and-replace without sed's regex escaping
brew "dust"         # du as a sorted tree
brew "duf"          # df as a readable table
brew "tealdeer"     # fast tldr pages
brew "glow"         # render Markdown in the terminal (`cheat` uses it)
brew "chafa"        # show images in the terminal (iTerm2 inline, falls back to blocks)
brew "aichat"       # Alt-E: describe a command, get the command (config in .config/aichat)
brew "llm"          # `llm cmd "..."` via llm-cmd; plugins installed by bootstrap.sh
brew "tree"
brew "htop"
brew "gh"

brew "git"
brew "git-filter-repo"
brew "git-lfs"
brew "gnu-sed"
brew "gnupg"
brew "go"
brew "gopls"        # Go language server
brew "graphviz"
brew "jq"
brew "yq"           # jq for YAML
brew "k6"
brew "mosh"
brew "opus"
brew "kubernetes-cli"
brew "kubectx"
brew "sofka"        # Kubernetes TUI in Rust (k9s alternative)
brew "railway"      # Railway CLI (`railway up`, `railway logs`)
brew "flyctl"       # Fly.io CLI (`fly deploy`, `fly logs`)
brew "mise"
brew "lefthook"     # git hooks manager (lefthook.yml) — pre-commit lint + secret scan
brew "shellcheck"   # shell linter (lefthook)
brew "shfmt"        # shell formatter (lefthook)
brew "stylua"       # Lua formatter (lefthook, Neovim config)
brew "gitleaks"     # secret scanner (lefthook)
brew "neovim"
brew "lua-language-server"
brew "nmap"
brew "node"
brew "pgvector"
brew "pipx"
brew "pnpm"
brew "r" if full      # r pulls gcc (~480MB) via openblas
brew "redis", restart_service: :changed
brew "rustup"            # keg-only; lib/rust.sh installs the toolchain (not the `rust` formula)
brew "solargraph"
brew "ssh-copy-id"
brew "starship"
brew "tmux"
brew "tpm"
brew "tree-sitter-cli"  # nvim-treesitter (main branch) compiles parsers with it
brew "unzip"
brew "uv"
brew "websocat"
brew "wget"
brew "yarn"
brew "yt-dlp"

# Terminal recording / content creation
brew "asciinema"    # record terminal sessions as .cast (embeddable, text-based)
brew "vhs"          # scriptable terminal recordings -> GIF/MP4/WEBM

# Taps
brew "derailed/k9s/k9s"
brew "oven-sh/bun/bun"
brew "stripe/stripe-cli/stripe"
brew "kenn-io/tap/roborev"
# docker/tap/sbx is installed separately in bootstrap.sh via
# `brew install docker/tap/sbx` (see https://docs.docker.com/ai/sandboxes/).
# brew bundle's stricter formula/cask split refuses to resolve it here.

# Casks
# Apps with their own updaters (iTerm2, Rectangle, OrbStack, Tailscale, VLC,
# Positron and the rest) are installed by bootstrap.sh from their vendors'
# installers; a Homebrew-managed copy fights the updater. What's left here is
# CLIs, fonts and Emacs, which nothing else keeps up to date.
cask "android-platform-tools"
cask "antigravity-cli"   # `agy`; Doom's agent-shell uses the ACP server from bootstrap.sh
cask "d12frosted/emacs-plus/emacs-plus-app"  # prebuilt Emacs 31 + native-comp; config is Doom
cask "font-commit-mono-nerd-font"
cask "font-fira-code-nerd-font"
cask "font-geist-mono-nerd-font"  # iTerm and Doom font (iterm2/DynamicProfiles/main.json)
cask "font-hack-nerd-font"
cask "font-iosevka-term-nerd-font"
cask "font-jetbrains-mono-nerd-font"  # badge font in iterm2/DynamicProfiles/ssh.json
cask "font-jetbrains-mono"
cask "font-maple-mono-nf"
cask "font-monaspice-nerd-font"  # "Monaspice" in font menus
cask "font-newsreader"
cask "font-sf-pro"       # macOS UI mockups in Figma; Segoe UI Variable has no cask (aka.ms/SegoeUIVariable)
cask "font-symbols-only-nerd-font"  # icons for Doom (nerd-icons)
cask "gcloud-cli"
cask "ngrok"
cask "quarto"            # standalone CLI for rendering outside Positron
