variable "cognitive_account_connection_api_keys" {
  description = <<EOT
Map of cognitive_account_connection_api_keys, attributes below
Required:
    - api_key (or both of the two fields below)
    - api_key_key_vault_id (with api_key_key_vault_secret_name, reads api_key from Key Vault instead)
    - api_key_key_vault_secret_name (with api_key_key_vault_id, reads api_key from Key Vault instead)
    - category
    - cognitive_account_id
    - name
Optional:
    - metadata
    - target
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_key                       = optional(string)
    api_key_key_vault_id          = optional(string)
    api_key_key_vault_secret_name = optional(string)
    category                      = string
    cognitive_account_id          = string
    name                          = string
    metadata                      = optional(map(string))
    target                        = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_api_keys : (
        v.api_key != null || (v.api_key_key_vault_id != null && v.api_key_key_vault_secret_name != null)
      )
    ])
    error_message = "must set api_key, or both api_key_key_vault_id and api_key_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_api_keys : (
        (v.api_key_key_vault_id == null) == (v.api_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both api_key_key_vault_id and api_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_api_keys : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]{2,32}$", v.name))
      )
    ])
    error_message = "`name` must be between 3 and 33 characters long, start with an alphanumeric character, and contain only alphanumeric characters, dashes(-) or underscores(_)."
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_api_keys : (
        v.api_key == null || (length(v.api_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_api_keys : (
        contains(["AIServices", "ApiManagement", "ApiKey", "AppConfig", "AppInsights", "AzureOpenAI", "BingLLMSearch", "CognitiveService", "CognitiveSearch", "GroundingWithBingSearch", "GroundingWithCustomSearch", "ModelGateway", "OpenAI", "Pinecone", "Serp", "Serverless"], v.category)
      )
    ])
    error_message = "must be one of: \"AIServices\", \"ApiManagement\", \"ApiKey\", \"AppConfig\", \"AppInsights\", \"AzureOpenAI\", \"BingLLMSearch\", \"CognitiveService\", \"CognitiveSearch\", \"GroundingWithBingSearch\", \"GroundingWithCustomSearch\", \"ModelGateway\", \"OpenAI\", \"Pinecone\", \"Serp\", \"Serverless\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_api_keys : (
        v.target == null || (length(v.target) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

