# Overview
Infrastructure-as-code templates for deploying an Azure Functions based ingestion pipeline with Azure OpenAI, Storage, Cognitive Search, and supporting resources. All company-specific details have been replaced with neutral placeholders so the repository can be shared publicly.

# Prerequisites
- Terraform >= 1.13 with the AzureRM provider.
- An Azure subscription with permissions to create resource groups, Function Apps, Cognitive Search, Application Insights, Key Vault, and managed identities.
- (Optional) Terraform Cloud account if you plan to use the remote backend defined in `Terraform/tf-backend.tf`.

# Getting Started
1. Clone the repository and switch into the `Terraform` directory.
2. Create or update the files under `Terraform/Env/` with your subscription-specific settings (environment name, location, location short code, etc.).
3. Populate sensitive values such as `msgraph_app_role_id` and `sharepoint_resource_object_id` via variable files or your preferred secrets management approach.
4. Authenticate with Azure (`az login`) and initialize Terraform: `terraform init`.
5. Plan deployments for an environment: `terraform plan -var-file=Env/TEST.tfvars`.

# CI/CD Pipeline Notes
The Azure DevOps pipeline definition in `Pipeline/devops-pipeline.yaml` references shared templates using generic names. Update the repository path, variable group names, and environment approvals to match your DevOps project before running it.

# Customization Checklist
- Replace placeholder domains (for example `contoso.sharepoint.com`) with your actual SharePoint tenant values.
- Update the `publisher_name` and `publisher_email` fields in `Terraform/az-apim.tf` with valid contact details.
- Adjust Function App application settings (storage container names, search index name, etc.) to align with your solution.
- Review the Terraform Cloud `organization` value if you intend to use the remote backend.

# Contributing
Issues and pull requests are welcome. Please remove or mask environment-specific secrets before submitting changes.