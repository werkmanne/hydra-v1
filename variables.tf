variable "aws_region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "us-east-1"
}

variable "aws_account_id" {
  description = "The AWS Account ID to assume role in."
  type        = string
  
}

variable "git_repo" {
  description = "The Git repository URL."
  type        = string
  
}

variable "git_repo_name" {
  description = "The Git repository name."
  type        = string
  
}

variable "git_repo_version" {
  description = "The Git repository version (branch, tag, or commit)."
  type        = string
  
}



variable "hydra_name" {
  description = "Hydra name with two-digit number (e.g., hydra01, hydra02)"
  type        = string
  validation {
    condition     = can(regex("^hydra[0-9]{2}$", var.hydra_name))
    error_message = "Hydra name must be 'hydra' followed by two digits (e.g., hydra01, hydra02)"
  }
}

variable "name" {
  description = "The name prefix for resources."
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod", "sandbox"], lower(var.environment))
    error_message = "Environment must be one of: dev, staging, prod, sandbox"
  }
}

variable "environment_name" {
  description = "Environment name with two-digit number (e.g., dev01, prod02)"
  type        = string
  validation {
    condition     = can(regex("^[a-z]+[0-9]{2}$", var.environment_name))
    error_message = "Environment name must be lowercase letters followed by two digits (e.g., dev01, prod02)"
  }
}


# Networking variables
variable "vpc_id" {
  description = "The VPC ID where resources will be deployed."
  type        = string
}
variable "subnet_ids" {
  description = "List of subnet IDs for the ElastiCache cluster."
  type        = list(string)
}
variable "allowed_security_group_ids" {
  description = "List of security group IDs allowed to access the ElastiCache cluster."
  type        = list(string)
  default     = []
}

# ElastiCache configuration variables
variable "instance_type" {
  description = "The instance type for the ElastiCache nodes."
  type        = string
} 
variable "engine_version" {
  description = "The version of the Valkey engine."
  type        = string
}
variable "apply_immediately" {
  description = "Whether to apply changes immediately."
  type        = bool
  default     = false
}

variable "automatic_failover_enabled" {
  description = "Whether to enable automatic failover."
  type        = bool
}

# Cluster configuration variables
variable "cluster_mode_enabled" {
  description = "Whether to enable cluster mode."
  type        = bool
}


variable "cluster_num_node_groups" {
  description = "Number of node groups for clustered mode."
  type        = number
}
variable "cluster_replicas_per_node_group" {
  description = "Number of replicas per node group for clustered mode."
  type        = number
}
variable "non_cluster_size" {
  description = "Number of nodes for non-clustered mode."
  type        = number
}

# Security variables
variable "kms_key_id" {
  description = "The KMS Key ID for encryption at rest."
  type        = string
  default     = ""
}

variable "auth_token" {
  description = "The authentication token for the ElastiCache cluster."
  type        = string
}

# Backup and maintenance variables
variable "snapshot_retention_limit" {
  description = "Number of days to retain backups."
  type        = number
  default     = 7
}
variable "maintenance_window" {
  description = "Preferred maintenance window."
  type        = string
  default     = "wed:03:00-wed:04:00"
}
variable "snapshot_window" {
  description = "Preferred snapshot window."
  type        = string
  default     = "05:00-09:00"
}



# monitoring variables
variable "cloudwatch_metric_alarms_enabled" {
  description = "Whether to enable CloudWatch metric alarms."
  type        = bool
  default     = false
}
variable "alarm_cpu_threshold_percent" {
  description = "CPU utilization threshold for CloudWatch alarms."
  type        = number
  default     = 80
  
}
variable "alarm_memory_threshold_bytes" {
  description = "Memory usage threshold in bytes for CloudWatch alarms."
  type        = number
  default     = 50000000
}

variable "notification_topic_arn" {
  description = "notification arn"  
}