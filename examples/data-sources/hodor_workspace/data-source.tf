data "hodor_workspace" "this" {}

output "workspace_name" {
  value = data.hodor_workspace.this.name
}
