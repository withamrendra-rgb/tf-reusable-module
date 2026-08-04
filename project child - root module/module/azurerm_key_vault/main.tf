resource "azurerm_key_vault" "kv" {
    name = "dev_kv"
    location = azurerm_resource_group.rgs.location
    resource_group_name = azurerm_resource_group.rgs.name
    tenant_id = data.azurerm_client_config.current.tenant_id
    sku_name = "standard"
    soft_delete_enabled = true
    purge_protection_enabled = false
}