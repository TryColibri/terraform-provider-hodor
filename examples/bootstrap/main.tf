terraform {
  # Write-only arguments, such as a connector's API key, need Terraform 1.11.
  required_version = ">= 1.11"

  required_providers {
    hodor = {
      source = "trycolibri/hodor"
    }
  }
}

# Reads HODOR_API_KEY and HODOR_WORKSPACE_ID.
provider "hodor" {}

variable "notion_api_key" {
  type      = string
  sensitive = true
  ephemeral = true
}

# People already in the workspace.
variable "support_members" {
  type    = set(string)
  default = ["alice@example.com", "bob@example.com"]
}

data "hodor_integration" "notion" {
  id = "int_k3x9q2m1abCD"
}

resource "hodor_connector" "notion" {
  integration        = data.hodor_integration.notion.id
  scope              = "shared"
  name               = "Notion"
  api_key_wo         = var.notion_api_key
  api_key_wo_version = 1
}

resource "hodor_group" "support" {
  name = "Support"
}

resource "hodor_group_membership" "support" {
  for_each = var.support_members

  group_id = hodor_group.support.id
  email    = each.value
}

resource "hodor_contract" "support" {
  name = "Support"
}

resource "hodor_contract_version" "support" {
  contract_id = hodor_contract.support.id

  permission_sets = [
    {
      connector_id = hodor_connector.notion.id
      tools        = data.hodor_integration.notion.tools
    },
  ]
  group_ids = [hodor_group.support.id]
}
