# resource "random_string" "suffix" {
#   length  = 6
#   upper   = false
#   special = false
# }

# resource "azurerm_resource_group" "this" {
#   name     = "rg-${var.prefix}"
#   location = var.location
#   tags     = var.tags
# }

# resource "azurerm_storage_account" "this" {
#   name                            = "st${var.prefix}${random_string.suffix.result}"
#   resource_group_name             = azurerm_resource_group.this.name
#   location                        = azurerm_resource_group.this.location
#   account_tier                    = "Standard"
#   account_replication_type        = "GRS"
#   min_tls_version                 = "TLS1_2"
#   https_traffic_only_enabled      = true
#   allow_nested_items_to_be_public = false
#   tags                            = var.tags

#   blob_properties {
#     delete_retention_policy {
#       days = 7
#     }
#   }
# }
