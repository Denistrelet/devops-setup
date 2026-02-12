#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BREWFILE="$ROOT_DIR/setup/Brewfile"

log() {
  printf "\n[%s] %s\n" "$(date +"%Y-%m-%d %H:%M:%S")" "$*"
}

has_cmd() {
  command -v "$1" >/dev/null 2>&1
}

ensure_xcode_cli() {
  if xcode-select -p >/dev/null 2>&1; then
    log "Xcode Command Line Tools already installed"
  else
    log "Installing Xcode Command Line Tools"
    xcode-select --install || true
    log "Finish the GUI installer, then re-run this script"
    exit 1
  fi
}

ensure_homebrew() {
  if has_cmd brew; then
    log "Homebrew already installed"
  else
    log "Installing Homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  if [[ -x "/opt/homebrew/bin/brew" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x "/usr/local/bin/brew" ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi

  log "Homebrew version: $(brew --version | head -n1)"
}

install_brew_bundle() {
  log "Updating Homebrew"
  brew update

  log "Installing package bundle from $BREWFILE"
  brew bundle --file="$BREWFILE"
}

ensure_zsh_baseline() {
  local zshrc="$HOME/.zshrc"

  if ! grep -q 'eval "$(mise activate zsh)"' "$zshrc" 2>/dev/null; then
    log "Adding mise activation to $zshrc"
    {
      echo ''
      echo '# DevOps bootstrap'
      echo 'eval "$(mise activate zsh)"'
      echo 'export EDITOR="code --wait"'
      echo 'alias k="kubectl"'
      echo 'alias tf="terraform"'
      echo 'alias tg="terragrunt"'
    } >> "$zshrc"
  else
    log "zsh baseline already configured"
  fi
}

print_post_install() {
  cat <<'TXT'

Setup completed.

Next commands to run manually:

1) Git + GitHub
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ssh-keygen -t ed25519 -C "you@example.com"
   pbcopy < ~/.ssh/id_ed25519.pub
   # Add the key at GitHub > Settings > SSH and GPG keys
   ssh -T git@github.com

2) Runtime versions via mise
   mise use -g node@lts
   mise use -g python@3.13
   mise use -g go@1.24

3) Container runtime
   colima start --cpu 4 --memory 8
   docker version

4) Cloud auth
   aws configure sso
   az login
   gcloud init

5) Kubernetes smoke test
   kubectl version --client
   kind create cluster --name dev
   kubectl cluster-info --context kind-dev

TXT
}

main() {
  ensure_xcode_cli
  ensure_homebrew
  install_brew_bundle
  ensure_zsh_baseline
  print_post_install
}

main "$@"
