output "s3_bucket_id" {
  description = "Name of the S3 bucket."
  value       = module.s3.bucket_id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket."
  value       = module.s3.bucket_arn
}

output "cloudfront_distribution_id" {
  description = "ID of the CloudFront distribution."
  value       = module.cloudfront.distribution_id
}

output "cloudfront_domain_name" {
  description = "Domain name assigned to the CloudFront distribution."
  value       = module.cloudfront.distribution_domain_name
}

output "route53_zone_id" {
  description = "ID of the Route 53 hosted zone."
  value       = aws_route53_zone.website.zone_id
}

output "nameservers" {
  description = "Route 53 nameservers to configure at GoDaddy."
  value       = aws_route53_zone.website.name_servers
}