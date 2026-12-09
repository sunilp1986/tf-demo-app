output "pet_names" {
  value = ["${module.pets.pet_names}"]
}

output "module_tags" {
  value = "${module.pets.tags}"
}
