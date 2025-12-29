locals {
 
  # Create Terraform resource ID following the naming convention
  # Format: service.envXX.region.hydraXX
  terraform_resource_id = "valkey.${var.environment}.${var.aws_region}.${var.hydra_name}"

  # AWS ElastiCache names can only contain: letters, numbers, hyphens
  aws_cluster_name = replace(local.terraform_resource_id, ".", "-")

  valkey_family = "valkey${split(var.engine_version, ".")[0]}"
}

data "aws_availability_zones" "available_zones" {
  state = "available"
}

# ElastiCache Valkey/Redis module
module "valkey" {
  source  = "cloudposse/elasticache-redis/aws"
  version = "2.0.0"

  name                 = local.aws_cluster_name
  enabled              = true
  
  # Networking configuration
  vpc_id                     = var.vpc_id
  subnets                    = var.subnet_ids
  availability_zones         = slice(data.aws_availability_zones.available_zones.names, 0, 3)
  allowed_security_group_ids = try(var.allowed_security_group_ids, [])

  
  # Environment-specific configuration
  cluster_mode_enabled                 = var.cluster_mode_enabled
  cluster_mode_num_node_groups         = var.cluster_mode_enabled ? var.cluster_num_node_groups : null
  cluster_mode_replicas_per_node_group = var.cluster_mode_enabled ? var.cluster_replicas_per_node_group : null
  
  # For non-clustered mode
  cluster_size               = var.cluster_mode_enabled ? 0 : var.non_cluster_size
  automatic_failover_enabled = var.automatic_failover_enabled
    
  # General configuration
  instance_type              = var.instance_type
  engine                     = "valkey"
  apply_immediately          = var.apply_immediately
  engine_version             = var.engine_version
  family                     = local.valkey_family
  description                = "ElastiCache Valkey Redis for ${var.environment} environment"

  # Security and encryption
  at_rest_encryption_enabled = true
  transit_encryption_enabled = true
  kms_key_id                 = var.environment == "prod" ? var.kms_key_id : null
  auth_token                 = var.auth_token
  
  # Backup and maintenance
  snapshot_retention_limit   = try(var.snapshot_retention_limit, 7)
  maintenance_window         = try(var.maintenance_window, "wed:03:00-wed:04:00")
  snapshot_window            = try(var.snapshot_window, "05:00-09:00")
  final_snapshot_identifier  = var.environment == "prod" ? "${var.name}-${var.hydra_name}-${var.environment}-final-snapshot" : null

  # High availability
  multi_az_enabled           = var.environment == "prod" ? true : false
  
  # Monitoring
  cloudwatch_metric_alarms_enabled = try(var.cloudwatch_metric_alarms_enabled, false)
  alarm_cpu_threshold_percent      = try(var.alarm_cpu_threshold_percent, 80)
  alarm_memory_threshold_bytes     = try(var.alarm_memory_threshold_bytes, 50000000)
  notification_topic_arn           = var.environment == "prod" ? var.notification_topic_arn : null

  # Optional: Custom Redis parameters

  parameter_group_name = var.environment == "prod" ? "default.valkey8.cluster.on" : "default.valkey8"
  create_parameter_group = false
}
