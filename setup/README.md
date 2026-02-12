# MacBook Air DevOps Setup (2026 baseline)

This folder provides a practical, from-scratch setup for a DevOps workstation on macOS.

## 1) Run bootstrap

```bash
cd "/Users/denst/Documents/New project"
./setup/bootstrap-devops-macos.sh
```

## 2) Connect GitHub account

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"

ssh-keygen -t ed25519 -C "you@example.com"
pbcopy < ~/.ssh/id_ed25519.pub
# Add at GitHub -> Settings -> SSH and GPG keys
ssh -T git@github.com
```

## 3) Install runtime versions with mise

```bash
mise use -g node@lts
mise use -g python@3.13
mise use -g go@1.24
```

## 4) Start containers locally

Pick one runtime:

- OrbStack (GUI) for easiest local Docker/Kubernetes
- Colima (CLI) for lightweight setup

If using Colima:

```bash
colima start --cpu 4 --memory 8
docker info
```

## 5) Cloud authentication

```bash
aws configure sso
az login
gcloud init
```

## 6) Terraform/Kubernetes quick checks

```bash
terraform version
terragrunt --version
kubectl version --client
helm version
kind create cluster --name dev
kubectl get nodes
```

## 7) Security baseline

- Enable FileVault and automatic macOS updates
- Use 1Password + SSH agent integration
- Prefer SSO and short-lived credentials over long-lived API keys
- Use `sops` + `age` for secrets in Git
- Add repo hooks:

```bash
pre-commit install
```

## Optional additions

Install only if needed:

- `ansible`
- `packer`
- `vault`
- `argocd`
- `fluxcd/tap/flux`
- `podman`

## Notes

- The Brewfile includes both OrbStack and Colima. Use one primary runtime.
- Re-run bundle safely at any time:

```bash
brew bundle --file=setup/Brewfile
```
