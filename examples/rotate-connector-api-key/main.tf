variable "notion_api_key" {
  type      = string
  sensitive = true
  ephemeral = true
}

resource "hodor_connector" "notion" {
  integration        = "int_k3x9q2m1abCD"
  scope              = "shared"
  name               = "Notion"
  api_key_wo         = var.notion_api_key
  api_key_wo_version = 2
}
