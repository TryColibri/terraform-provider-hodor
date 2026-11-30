# People already in the workspace.
variable "support_members" {
  type    = set(string)
  default = ["alice@example.com", "bob@example.com"]
}

resource "hodor_group" "support" {
  name = "Support"
}

resource "hodor_group_membership" "support" {
  for_each = var.support_members

  group_id = hodor_group.support.id
  email    = each.value
}
