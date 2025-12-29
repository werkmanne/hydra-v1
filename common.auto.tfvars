# Common Valkey Configuration (Applied to all environments)

name = "valkey"
hydra_name = "hydra01"

# Engine Configuration
engine_version = "8.1"
apply_immediately = true
automatic_failover_enabled = true

# Backup Configuration
snapshot_retention_limit = 1
maintenance_window = "sun:02:00-sun:03:00"
snapshot_window = "03:00-04:00"

# Monitoring Configuration
cloudwatch_metric_alarms_enabled = false
alarm_cpu_threshold_percent = 80
alarm_memory_threshold_bytes = 50000000