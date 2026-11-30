data "hodor_integration" "notion" {
  id = "int_k3x9q2m1abCD"
}

resource "hodor_connector" "notion" {
  integration = data.hodor_integration.notion.id
  scope       = "personal"
  name        = "Notion"
}

resource "hodor_group" "support" {
  name = "Support"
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
