output "cloud_resources_enabled" { value = local.enabled }
output "cluster_name" { value = local.enabled ? module.cluster[0].cluster_name : null }
output "registry_url" { value = local.enabled ? module.registry[0].repository_url : null }
output "database_endpoint" { value = local.enabled ? module.database[0].endpoint : null }
