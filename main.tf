provider "aws" {
  region = var.aws_region
}
data "aws_availability_zones" "available" {}
resource "aws_subnet" "this" {
  vpc_id     = var.vpc_id
  cidr_block = var.cidr_block
  availability_zone = data.aws_availability_zones.available.names[0]
tags = {
  Name = var.subnet_Name
}
}