---
page_title: "Managing contract versions"
subcategory: "Guides"
description: |-
  Change what a Hodor contract grants, disable and enable it, roll it back, and manage it alongside the Hodor app.
---

# Managing contract versions

A contract grants the members of some groups, through their AI agents, tools of some connectors. The guide [Resource model](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/guides/resource-model) defines these concepts.

What a contract grants is never edited in place. Each change creates a new version of the contract, set at once, and Hodor keeps the earlier ones. The most recent version is the contract's current version: it applies while the contract is enabled, so the agents move from one grant to the next in one step. This guide changes what a contract grants, disables and enables it, rolls it back, and shows how to share it with the Hodor app.

In Terraform, a contract is two resources: a `hodor_contract`, which holds its name and whether it is enabled, and one `hodor_contract_version`, which holds what it grants. Declare one `hodor_contract_version` per contract. With two, each apply makes the version Terraform creates last the current one.

## Change what a contract grants

Edit the `hodor_contract_version` resource: a permission set, a tool, a group or `code_mode`. A version is never edited, so Terraform plans a replacement (the plan, abridged):

```text
  # hodor_contract_version.support must be replaced
-/+ resource "hodor_contract_version" "support" {
      ~ code_mode = false -> true # forces replacement

Plan: 1 to add, 0 to change, 1 to destroy.
```

When you apply it:

1. Terraform removes the old version from the state. Hodor keeps it, and it stays the current version until the new one exists.
2. Terraform creates the new version, which becomes the current version at once.

The contract always has a current version during the apply, so `create_before_destroy` is not needed.

A permission set that grants `data.hodor_integration.x.tools` lists every tool by name. When the catalog adds a tool to the integration, the next plan shows a new version, and the tool is granted once you apply it.

Edit the `hodor_contract` resource itself (`name`, `description`, `access_requests_enabled`) to change it in place: no version is created.

## Disable a contract

Set `enabled = false` on the `hodor_contract` and apply. The contract and its agents stay, and its agents are blocked. A version created while the contract is disabled is stored and becomes the current version, but grants nothing until the contract is enabled.

To delete the contract, destroy the `hodor_contract` resource instead. Hodor deletes every version of it.

## Enable a contract

Set `enabled = true`, or remove the line, and apply. The current version applies again, and no version is created.

The apply fails with `409`, and nothing changes, when the current version names a connector the workspace no longer has. Edit the `hodor_contract_version` so that it no longer names it, apply, then enable the contract.

## Roll back

Restore the earlier configuration of the `hodor_contract_version` and apply. Terraform replaces the version, and Hodor creates a new version with that configuration, under a new number. It becomes the current version and applies at once if the contract is enabled.

Importing an earlier version into the state does not make it the current version: only creating a version does.

## Coexist with the Hodor app

The Hodor app shows a contract as *Draft* or *Published*, and edits it through a draft. The table maps the Terraform configuration to what the app shows, and to the app's action that does the same.

| Terraform | The Hodor app shows | The app's action |
|---|---|---|
| `enabled = true` and a `hodor_contract_version` | *Published*: the version's permission sets and groups apply | *Publish* |
| `enabled = false` | *Draft*: nothing the contract grants applies | *Unpublish* |
| `enabled = true` and no `hodor_contract_version` | *Draft*: the contract grants nothing | none |
| `enabled = true` and a changed `hodor_contract_version`, applied | *Published*, the draft reset to the new version | *Publish changes* |
| `enabled = false` and a changed `hodor_contract_version`, applied | *Draft*: the new version is stored and grants nothing until the contract is enabled | none |

Manage each contract from Terraform or from the Hodor app, not both:

- Each version Terraform creates resets the contract's draft in the app to it, and drops the draft's unpublished changes.
- Publishing from the app creates a new version, which becomes the current version. Terraform's version still reads the same, so the next plan shows no change. Run `terraform apply -replace=hodor_contract_version.<name>` to make Terraform's configuration the current version again.
- Publishing or unpublishing in the app changes `enabled`. The next plan sets it back to what the configuration says.

## When an apply fails

- **`409` naming a connector.** A version names a connector the workspace no longer has. Nothing is written, and the current version stays. Remove the connector from the version's `permission_sets` and apply.
- **`409` on a deleted policy.** The current version attaches a workspace policy that was deleted. The error does not name the policy, and Terraform cannot remove it: each version it creates keeps the current version's policies. In the Hodor app, detach the policy from the contract's draft if it still lists it, then publish the contract: the published version, without the policy, becomes the current version. Apply again.
- **`422` naming a tool.** A permission set names a tool its connector does not have. Use the names `data.hodor_integration.x.tools` lists.
