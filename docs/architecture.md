# Architecture Overview

## Goal

Provide a minimal, production-style project skeleton where Terraform changes are validated automatically and documentation is continuously generated.

## Pipeline Stages

- Validate stage: `terraform fmt`, `terraform validate`, `terraform plan`
- Deploy stage: `terraform apply` on `main`
- Docs stage: build Doxygen HTML and upload as CI artifact

## Extension Ideas

- Add environment folders (`terraform/envs/dev`, `terraform/envs/prod`)
- Add policy checks (e.g., OPA, tfsec, checkov)
- Publish Doxygen docs to GitHub Pages
