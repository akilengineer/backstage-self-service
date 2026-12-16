
# Route 53 hosted zone
resource "aws_route53_zone" "website" {
  name = var.domain_name

  tags = var.tags
}

# ACM DNS validation records
resource "aws_route53_record" "acm_validation" {
  for_each = {
    for dvo in aws_acm_certificate.website.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  zone_id         = aws_route53_zone.website.zone_id
  name            = each.value.name
  type            = each.value.type
  records         = [each.value.record]
  ttl             = 60
  allow_overwrite = true
}

# ACM certificate validation
resource "aws_acm_certificate_validation" "website" {
  provider                = aws.use1
  certificate_arn         = aws_acm_certificate.website.arn
  validation_record_fqdns = [
    for record in aws_route53_record.acm_validation : record.fqdn
  ]
}

# CloudFront apex domain A record
resource "aws_route53_record" "cloudfront_a" {
  zone_id = aws_route53_zone.website.zone_id
  name    = var.domain_name
  type    = "A"

  alias {
    name                   = module.cloudfront.distribution_domain_name
    zone_id                = module.cloudfront.distribution_hosted_zone_id
    evaluate_target_health = false
  }
}

# CloudFront apex domain AAAA record
resource "aws_route53_record" "cloudfront_aaaa" {
  zone_id = aws_route53_zone.website.zone_id
  name    = var.domain_name
  type    = "AAAA"

  alias {
    name                   = module.cloudfront.distribution_domain_name
    zone_id                = module.cloudfront.distribution_hosted_zone_id
    evaluate_target_health = false
  }
}

# Route 53 nameservers
output "route53_nameservers" {
  description = "Nameservers to configure at the domain registrar."
  value       = aws_route53_zone.website.name_servers
}
