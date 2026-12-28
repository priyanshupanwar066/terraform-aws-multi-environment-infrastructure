module "dev-infra" {
  source = "./infra-app"
  env = "dev"
  bucket-name = "infra-app-bucket-9758947078"
  instance_count = 1
  instance_type = "t3.micro"
  ec2_ami = "ami-0864a011ed449f3f0"
  hash_key = "studentID"
}

module "prd-infra" {
  source = "./infra-app"
  env = "prd"
  bucket-name = "infra-app-bucket-9758947078"
  instance_count = 2
  instance_type = "t3.small"
  ec2_ami = "ami-0864a011ed449f3f0"
  hash_key = "studentID"
}

module "stg-infra" {
  source = "./infra-app"
  env = "stg"
  bucket-name = "infra-app-bucket-9758947078"
  instance_count = 1
  instance_type = "t3.small"
  ec2_ami = "ami-0864a011ed449f3f0"
  hash_key = "studentID"
}