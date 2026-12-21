terraform {
  backend "s3" {
    bucket = "sujanasree"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}