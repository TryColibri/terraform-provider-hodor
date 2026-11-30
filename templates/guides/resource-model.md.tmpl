---
page_title: "Resource model"
subcategory: "Guides"
description: |-
  What Hodor's concepts are (workspace, member, group, integration, connector, agent, contract, contract version, permission set, Code Mode), the resource or data source that manages each one, and how they reference each other.
---

# Resource model

Hodor stands between your members' AI agents and your company's tools. Each member connects an AI client, such as Claude, ChatGPT or Cursor, to Hodor, and it acts there as their agent. On every tool call, Hodor checks what the agent's contract grants, runs the call with the connector's account, and records it.

This page defines each concept once, in the order they build on each other, then names the resource or data source that manages it.

## Workspace

A workspace is your organization in Hodor: its members, groups, connectors and contracts. The provider manages one workspace, the one its `workspace_id` names, and every resource and data source belongs to it.

Read it with [`data "hodor_workspace"`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/data-sources/workspace).

## Members and groups

A member is a person who has joined the workspace. Members join the workspace in the Hodor app.

A group is a named set of members. A contract is granted to groups.

Manage a group with [`hodor_group`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/resources/group), and each of its members with one [`hodor_group_membership`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/resources/group_membership): the group's ID and the member's email. A membership leaves the group's other members as they are, so a group can also hold members added in the Hodor app.

## Integrations and connectors

An integration is a service in the workspace's catalog, such as Notion or Linear, and the tools it offers. The catalog holds the integrations Hodor offers every workspace and the ones a workspace adds itself in the Hodor app.

An integration is named by its ID. Copy an integration's ID in the Hodor app, in Connectors > New Connector: open the integration, and the ID is under its name, with a button that copies it. Read an integration with [`data "hodor_integration"`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/data-sources/integration), by its `id`. Its `tools` lists the names of its tools.

A connector is an integration installed in the workspace, under a name, with the account its tools are called with. Its `scope` says whose account:

- `shared`: one account for the whole workspace. For an integration that takes an API key, the connector gets it through `api_key_wo`.
- `personal`: each member connects their own account, in the Hodor app.

Manage a connector with [`hodor_connector`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/resources/connector). An OAuth connector is connected in the Hodor app.

## Agents

An agent (an *agent identity* in the Hodor app) is what a member's AI client acts as in Hodor. A member has at most one agent per contract, and it can call only what that contract grants. Members connect their AI clients from the client or the Hodor app.

## Contracts

A contract says which members, through their agents, may call which tools of which connectors. It grants:

- the tools of each connector, as one **permission set** per connector: the connector and the names of its tools;
- to the members of its **groups**;
- with **Code Mode** or without it. With Code Mode, the agents get two tools, search and execute, in place of the tool list, and every call still passes the contract's rules.

A contract is **enabled** or **disabled**. While it is disabled, its agents are blocked.

What a contract grants is held in its **versions**. A version sets the contract's permission sets, groups and Code Mode at once, and is never edited: each change creates a new version. The contract's **current version** is its most recent one, and it applies while the contract is enabled. Hodor keeps every version until the contract is deleted.

The provider manages a contract with two resources:

| Resource | Holds | A change |
|---|---|---|
| [`hodor_contract`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/resources/contract) | the contract's name, description, whether its members may ask for more access, and whether it is enabled | is made in place, at once |
| [`hodor_contract_version`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/resources/contract_version) | what the contract grants: its permission sets, its groups and Code Mode | creates a new version |

Write a permission set in the version's `permission_sets`, or build it with [`data "hodor_permission_set"`](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/data-sources/permission_set). Declare one `hodor_contract_version` per contract.

The guide [Managing contract versions](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs/guides/managing-contract-versions) covers changes, disabling and rollbacks.

## How the resources reference each other

Each arrow is an attribute one block reads from another: `hodor_connector`'s `integration` takes `data.hodor_integration.x.id`, for example, or the integration's ID written down.

```text
data.hodor_integration ------id------> hodor_connector
          |                                  |
        tools                                id
          |                                  |
          +---------------> permission set <-+
                                   |
                            permission_sets
                                   |
                                   v
hodor_contract ---id---> hodor_contract_version <---id--- hodor_group
                                                               |
                                                               id
                                                               |
                                                               v
                                                    hodor_group_membership
```

Refer to a resource of the configuration by its attribute rather than writing its ID down, so that Terraform orders the operations and the configuration works in any workspace.

## Managed in the Hodor app

The provider manages connectors, groups, memberships, contracts and contract versions. Manage these in the Hodor app:

- the workspace's members;
- the integrations a workspace adds to its catalog;
- personal and OAuth connections;
- agents.
