resource "aws_s3_bucket" "blog_bucket" {
  bucket        = "raj-cloud-portfolio-blog-12345"
  force_destroy = true

  tags = {
    Name        = "Cloud Portfolio Blog"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_website_configuration" "blog_website" {
  bucket = aws_s3_bucket.blog_bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.blog_bucket.id
  key          = "index.html"
  source       = "index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.blog_bucket.id
  key          = "error.html"
  source       = "error.html"
  content_type = "text/html"
}
resource "aws_cloudfront_distribution" "cdn" {

  origin {
    domain_name              = aws_s3_bucket.blog_bucket.bucket_regional_domain_name
    origin_id                = "s3-blog-origin"
    origin_access_control_id = aws_cloudfront_origin_access_control.oac.id
  }



  enabled             = true
  default_root_object = "index.html"

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "s3-blog-origin"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name = "Cloud Portfolio CDN"
  }
}
resource "aws_cloudfront_origin_access_control" "oac" {
  name                              = "s3-blog-oac"
  description                       = "OAC for S3 Cloud Portfolio"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}


