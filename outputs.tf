output "arn" {
  description = "ARN of the ElastiCache cluster"
  value       = module.valkey.arn
}

output "primary_endpoint_address" {
  description = "Primary endpoint address of the ElastiCache cluster"
  value       = module.valkey.endpoint
}

output "reader_endpoint_address" {
  description = "Reader endpoint address of the ElastiCache cluster"
  value       = module.valkey.reader_endpoint_address
}