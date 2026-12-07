locals {
  # Only roles listed here are assigned at subscription scope. Other custom
  # roles are assigned at narrower scopes by the consuming repositories.
  custom_role_assignments = {
    "Application Gateway Backend Health Reader" = {
      principal_id = var.reader_group_id
    },
  }
}

