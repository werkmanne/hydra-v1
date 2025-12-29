# Backend configuration for production environment
aws_account_id = "123456789012"

environment = "prod"
aws_region = "eu-west-2"
environment_name = "prod01"

# Valkey Configuration
instance_type = "cache.r6g.large"

# Cluster Configuration - Enable cluster mode for production
cluster_mode_enabled = true
cluster_num_node_groups = 2
cluster_replicas_per_node_group = 1
non_cluster_size = 0  # Set to 0 when cluster mode is enabled


# Networking (Replace with your actual values)
vpc_id    = "vpc-02ac6e48611105616"
subnet_ids = ["subnet-0c3f995b4655a5c5b", "subnet-087d8107cfe2ae9d6", "subnet-09dedf16e3b9f236b"]

# Security - Use proper values for production
auth_token = "dev-valkey-auth-token-12345"  # Use a secure random token generated outside of version control
kms_key_id = ""
allowed_security_group_ids = []
notification_topic_arn = ""

# Override monitoring for production
cloudwatch_metric_alarms_enabled = true
snapshot_retention_limit = 7  # Keep backups longer in production