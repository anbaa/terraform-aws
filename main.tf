# Look up the security group by name inside the given VPC
data "aws_security_group" "target" {
  name   = var.security_group_name
  vpc_id = var.vpc_id
}

# Pick a subnet in that VPC (first one found).
# If you need a specific subnet (public/private), see note below.
data "aws_subnets" "vpc_subnets" {
  filter {
    name   = "vpc-id"
    values = [var.vpc_id]
  }
}

resource "aws_instance" "ms_webserver1" {
  ami           = var.ami_id
  instance_type = var.instance_type

  subnet_id              = data.aws_subnets.vpc_subnets.ids[0]
  vpc_security_group_ids = [data.aws_security_group.target.id]

  root_block_device {
    volume_size = var.root_volume_size_gb
    volume_type = "gp3"
  }

  tags = {
    Name = var.instance_name
  }
}