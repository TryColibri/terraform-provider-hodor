---
page_title: "Rotating a connector's API key"
subcategory: "Guides"
description: |-
  Send a new API key to a shared Hodor connector by changing api_key_wo_version, without replacing the connector.
---

# Rotating a connector's API key

A shared connector holds one account for the whole workspace: every call an agent makes to its tools is made with the API key set in `api_key_wo`. The key is a [write-only argument](https://developer.hashicorp.com/terraform/language/resources/ephemeral#write-only-arguments): Terraform sends it to Hodor and never stores it, so it cannot tell when the key changes. `api_key_wo_version` tells it: the key is sent when the connector is created, and again each time `api_key_wo_version` changes.

Only a shared connector of an integration that takes an API key, or `user:password` for basic auth, has one. Rotate a password the same way. A personal or OAuth connector is connected in the Hodor app.

## The configuration

The connector below has had its key rotated once: `api_key_wo_version` went from `1` to `2`, and the new key is in `TF_VAR_notion_api_key`.

```terraform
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
```

## Rotate the key

1. Make the new key with the integration's provider. Keep the old key valid for now.
2. Set the new key as `TF_VAR_notion_api_key` in the environment Terraform runs in.
3. Change `api_key_wo_version`, for example from `1` to `2`. Any change counts, up or down.
4. Run `terraform plan`. Terraform updates the connector in place (the plan, abridged):

   ```text
     # hodor_connector.notion will be updated in-place
     ~ resource "hodor_connector" "notion" {
         ~ api_key_wo_version = 1 -> 2
           name               = "Notion"
       }

   Plan: 0 to add, 1 to change, 0 to destroy.
   ```

5. Run `terraform apply`. Hodor checks the key with the provider when the provider offers a check, then stores it.
6. Revoke the old key with the provider.

If Hodor refuses the key, the apply fails and the state keeps the previous `api_key_wo_version`. Fix the key and apply again: the key is sent again.

~> **Note:** Changing `api_key_wo` alone sends nothing. Change `api_key_wo_version` with it.

## Stop managing the key

Remove both `api_key_wo` and `api_key_wo_version` and apply. The connector keeps its key. Setting one without the other fails validation.
