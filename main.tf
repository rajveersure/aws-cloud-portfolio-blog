resource "aws_s3_bucket" "blog_bucket" {
  bucket = "raj-cloud-portfolio-blog-12345"
  force_destroy = true

  tags = {
    Name        = "Cloud Portfolio Blog"
    Environment = "Dev"
  }
}
