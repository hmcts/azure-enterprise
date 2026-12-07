# The following locals are used to define base Azure
# provider paths and resource types
locals {
  provider_path = {
    management_groups = "/providers/Microsoft.Management/managementGroups/"
  }

  custom_roles = {
    "Application Gateway Backend Health Reader" = {
      description = "View backend health on the Application Gateway"
      scope       = "/providers/Microsoft.Management/managementGroups/HMCTS"
      actions     = ["Microsoft.Network/applicationGateways/backendhealth/action"]
    },
    "Azure Managed Redis Flush Operator" = {
      description = "Read and flush Azure Managed Redis databases. Cannot modify or delete the cache."
      scope       = "/providers/Microsoft.Management/managementGroups/HMCTS"
      actions = [
        "Microsoft.Resources/subscriptions/resourceGroups/read",
        "Microsoft.Cache/locations/operationsStatus/read",
        "Microsoft.Cache/redisEnterprise/read",
        "Microsoft.Cache/redisEnterprise/operationResults/read",
        "Microsoft.Cache/redisEnterprise/databases/read",
        "Microsoft.Cache/redisEnterprise/databases/operationResults/read",
        "Microsoft.Cache/redisEnterprise/databases/flush/action",
      ]
    },
  }
}
