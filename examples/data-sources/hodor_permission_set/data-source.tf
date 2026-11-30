data "hodor_integration" "notion" {
  id = "int_k3x9q2m1abCD"
}

data "hodor_integration" "linear" {
  id = "int_7RfT2nW8yHcJ"
}

resource "hodor_connector" "notion" {
  integration = data.hodor_integration.notion.id
  scope       = "personal"
  name        = "Notion"
}

resource "hodor_connector" "linear" {
  integration = data.hodor_integration.linear.id
  scope       = "personal"
  name        = "Linear"
}

data "hodor_permission_set" "notion" {
  connector_id = hodor_connector.notion.id
  tools        = data.hodor_integration.notion.tools
}

data "hodor_permission_set" "linear" {
  connector_id = hodor_connector.linear.id
  tools = [
    for name in data.hodor_integration.linear.tools : name
    if strcontains(name, "__get_") || strcontains(name, "__list_")
  ]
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
    data.hodor_permission_set.notion.value,
    data.hodor_permission_set.linear.value,
  ]
  group_ids = [hodor_group.support.id]
}
