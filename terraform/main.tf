resource "random_pet" "deployment_id" {
  length = 2
  prefix = var.project_name
}
