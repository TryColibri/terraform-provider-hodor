data "hodor_integration" "notion" {
  id = "int_k3x9q2m1abCD"
}

output "notion_tools" {
  value = data.hodor_integration.notion.tools
}
