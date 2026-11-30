---
page_title: "Getting started"
subcategory: "Guides"
description: |-
  What Hodor does, then a Hodor workspace set up from scratch with Terraform: a connector, a group and its members, and a contract that grants the group the connector's tools.
---

# Getting started

Hodor gives your members' AI agents access to your company's tools, and decides on every call what each agent may do. Each member connects an AI client, such as Claude, ChatGPT or Cursor, to Hodor, and it acts there as their agent. A connector brings a service such as Notion into your workspace, with the account its tools are called with. A contract grants the members of some groups, through their agents, tools of some connectors.

This guide builds that chain for one team with one configuration, in that order: a Notion connector, a support group and its members, then a contract that grants the group every Notion tool. Once it is applied, each support member whose AI client is connected to Hodor can call Notion's tools through it. The guide [Resource model](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/guides/resource-model) defines each concept and the resource that manages it.

## Before you start

- Install Terraform 1.11 or later. A connector's API key is a [write-only argument](https://developer.hashicorp.com/terraform/language/resources/ephemeral#write-only-arguments), which needs it.
- Make a workspace API key in the Hodor app, in Settings > API keys. A workspace owner makes it; in a workspace with no owner, an admin does. Set it as `HODOR_API_KEY` in the environment Terraform runs in.
- Copy the workspace ID from the same page, Settings > API keys, and set it as `HODOR_WORKSPACE_ID`.
- Invite the group's members to the workspace in the Hodor app. A membership names a person who is already a member of the workspace.
- Copy the Notion integration's ID in the Hodor app, in Connectors > New Connector: open the integration, and the ID is under its name, with a button that copies it. Put it in place of the configuration's `int_k3x9q2m1abCD`.
- Set the Notion API key as `TF_VAR_notion_api_key`. The variable is [ephemeral](https://developer.hashicorp.com/terraform/language/values/variables#exclude-values-from-state), so Terraform writes the key to no plan or state file.

## Write the configuration

```terraform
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
```

- `data "hodor_integration" "notion"` reads the Notion integration from the workspace's catalog, by its ID, with the names of its tools.
- `hodor_connector.notion` installs it as a shared connector: one Notion account, the API key's, for the whole workspace.
- `hodor_group.support` and one `hodor_group_membership` per email make the support group.
- `hodor_contract.support` is the contract, enabled. `hodor_contract_version.support` is what it grants: every Notion tool, to the support group. To grant fewer tools, list the names you want in `tools` instead.

## Apply it

Run `terraform init`, then `terraform apply`. Terraform reads the Notion integration from the catalog, then creates:

1. the connector, and sends it the API key;
2. the group, then one membership per member;
3. the contract, enabled;
4. the contract's first version. It is the contract's current version: from then on, the support group's members get the Notion tools it lists, through their agents.

Run `terraform plan` again: it shows no change.

Each support member then connects their AI client to Hodor, from the client or from the Hodor app, as their agent on the support contract.

## Next steps

- Change what the contract grants, disable it or roll it back: [Managing contract versions](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/guides/managing-contract-versions).
- Rotate the Notion API key: [Rotating a connector's API key](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/guides/rotating-connector-api-key).
