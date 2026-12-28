resource "aws_s3_bucket" "terra-app" {
  bucket = "${var.env}-${var.bucket-name}"

  tags = {
    Name        = "${var.env}-${var.bucket-name}"
    Environment = var.env
  }
}
