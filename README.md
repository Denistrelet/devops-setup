# Terraform + CI/CD + Doxygen Starter

This repository is a starter project that combines:

- Terraform infrastructure as code
- CI/CD with GitHub Actions
- Technical documentation with Doxygen

## Project Structure

- `terraform/`: Terraform configuration
- `.github/workflows/ci-cd.yml`: CI/CD pipeline
- `Doxyfile`: Doxygen configuration
- `docs/`: Markdown documentation and generated docs output
- `include/` and `src/`: Sample code to demonstrate Doxygen API docs

## Terraform Commands

```bash
cd terraform
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## CI/CD Pipeline

The GitHub Actions workflow does:

1. Terraform `init`, `fmt -check`, `validate`, and `plan`
2. Terraform `apply` on pushes to `main`
3. Doxygen docs generation and artifact upload

## Doxygen Local Build

```bash
doxygen Doxyfile
```

Generated HTML docs are written to:

- `docs/html/index.html`

## Notes

This starter uses the `random_pet` resource to keep it cloud-agnostic.
Replace files under `terraform/` with your real AWS/Azure/GCP resources when ready.

Branch protection PR test.
