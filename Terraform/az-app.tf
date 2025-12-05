# App permission (privileged)
resource "azuread_app_role_assignment" "function_msgraph_permissions" {
  app_role_id         = var.msgraph_app_role_id
  principal_object_id = azurerm_linux_function_app.func.identity.0.principal_id
  resource_object_id  = var.sharepoint_resource_object_id
}
