terraform {
  backend "azurerm" {
    storage_account_name = "sttfstatemb4821"
    container_name       = "tfstate"
    key                  = "platform-lab.tfstate"
    use_azuread_auth     = true
  }
}
