output "bucket_name" {
  value = aws_s3_bucket.blog_bucket.bucket
}
output "cloudfront_domain" {
  value = aws_cloudfront_distribution.cdn.domain_name
}
output "alb_dns_name" {
  value = aws_lb.app_lb.dns_name
}
