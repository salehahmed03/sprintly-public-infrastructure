terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region  = var.region
  profile = var.profile != "" ? var.profile : null
}

resource "aws_ec2_instance_state" "managed" {
  for_each    = var.instance_ids
  instance_id = each.value
  state       = var.desired_state
}
