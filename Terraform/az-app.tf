# App permission (privileged)
resource "azuread_app_role_assignment" "function_msgraph_permissions" {
  app_role_id         = "883ea226-0bf2-4a8f-9f9d-92c9162a727d" # Sites.selected (application permission) # "a82116e5-55eb-4c41-a434-62fe8a61c773" Privileged
  principal_object_id = azurerm_linux_function_app.func.identity.0.principal_id
  resource_object_id  = "a6fffbaf-7248-41d7-b4f9-d7158829ecc4" # Office 365 SharePoint Online
}
