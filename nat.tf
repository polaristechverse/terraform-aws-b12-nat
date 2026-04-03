resource "aws_eip" "moduleeip" {
  count  = var.env == "Prod" ? 1 : 0
  domain = "vpc"
}

resource "aws_nat_gateway" "demomoduleNGW" {
  count         = var.env == "Prod" ? 1 : 0
  allocation_id = aws_eip.moduleeip.0.id
  subnet_id     = var.Public_Subnet_1
  tags = {
    Name = "${var.vpc_name}-NGW"
  }
}