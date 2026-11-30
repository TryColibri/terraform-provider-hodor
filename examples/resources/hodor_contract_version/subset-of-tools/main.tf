data "hodor_integration" "linear" {
  id = "int_7RfT2nW8yHcJ"
}

resource "hodor_connector" "linear" {
  integration = data.hodor_integration.linear.id
  scope       = "personal"
  name        = "Linear"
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
      connector_id = hodor_connector.linear.id
      # Linear's read tools only.
      tools = [
        for name in data.hodor_integration.linear.tools : name
        if strcontains(name, "__get_") || strcontains(name, "__list_")
      ]
    },
  ]
  group_ids = [hodor_group.support.id]
}
