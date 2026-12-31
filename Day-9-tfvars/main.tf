resource "aws_instance" "name-3" {
    ami           = "ami-03bb220679d2049ac" # Replace with a valid AMI ID for your region
    instance_type = "t3.micro"
}