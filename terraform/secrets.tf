resource "time_sleep" "wait_rbac" {
  depends_on      = [azurerm_role_assignment.kv_admin]
  create_duration = "60s"
}

resource "azurerm_key_vault_secret" "db_password" {
  name            = "db-admin-password"
  value           = random_password.pg.result
  key_vault_id    = azurerm_key_vault.main.id
  content_type    = "text/plain"
  expiration_date = "2027-12-31T00:00:00Z"
  depends_on      = [time_sleep.wait_rbac]
}
