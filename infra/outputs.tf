output "resource_group_name" {
  description = "Provisioned Azure Resource Group"
  value       = azurerm_resource_group.rg.name
}

output "vm_name" {
  description = "Provisioned Jenkins Agent VM Name"
  value       = azurerm_linux_virtual_machine.jenkins_agent_vm.name
}

output "vm_public_ip" {
  description = "Public IP address of the Jenkins Agent VM"
  value       = azurerm_public_ip.pip.ip_address
}