# Add local project variables here -->
locals {

}

# Input Variables
variable "msgraph_app_role_id" {
	type        = string
	description = "App role ID for the Microsoft Graph permission assigned to the function app."
}

variable "sharepoint_resource_object_id" {
	type        = string
	description = "Object ID of the SharePoint Online enterprise application in your tenant."
}

