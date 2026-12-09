terraform {
  required_version = ">= 0.11, < 0.12"

  backend "local" {
    path = "terraform.tfstate"
  }
}

provider "random" {
  version = "~> 2.3"
}

provider "local" {
  version = "~> 1.4"
}

module "pets" {
  source = "git::https://github.com/sunilp1986/terraform-demo-pets.git?ref=v1.0.0"

  name_prefix = "${var.app_name}"
  pet_count   = "${var.pet_count}"
  tags        = "${var.tags}"
}
