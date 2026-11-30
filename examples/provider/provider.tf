terraform {
  # Write-only arguments, such as a connector's API key, need Terraform 1.11.
  required_version = ">= 1.11"

  required_providers {
    hodor = {
      source = "trycolibri/hodor"
    }
  }
}

# Reads the workspace API key from HODOR_API_KEY and the workspace ID from
# HODOR_WORKSPACE_ID.
provider "hodor" {}
