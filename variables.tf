variable "app_name" {
  description = "Application name, used as the pet name prefix"
  default     = "demo"
}

variable "pet_count" {
  description = "Number of pet names"
  default     = 2
}

variable "tags" {
  type = "map"

  default = {
    owner = "platform-team"
  }
}
