# Each member connects their own Notion account in the Hodor app.
resource "hodor_connector" "notion" {
  integration = "int_k3x9q2m1abCD"
  scope       = "personal"
  name        = "Notion"
}
