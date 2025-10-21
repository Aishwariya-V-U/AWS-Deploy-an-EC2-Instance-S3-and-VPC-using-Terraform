# Specify the AWS provider
provider "aws" {
  region = "us-east-1"  # change region if needed
}

# Create the EC2 instance
resource "aws_instance" "my_ec2" {
  ami           = "ami-052064a798f08f0d3"   # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  key_name      = "MyWindowsKeyPair"
  tags = {
    Name = "TerraformEC2"
  }
}