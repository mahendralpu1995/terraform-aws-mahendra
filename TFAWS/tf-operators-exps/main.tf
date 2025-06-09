terraform {}

#number List
variable "num_list" {
  type = list(number)
  default = [1,2,3,4,5]
}

#object list of person
variable "person_list" {
  type = list(object({
    fname = string
    lname = string
  }))
  default = [ {
    fname = "raju"
    lname = "swami"
  },{
    fname = "mahendra"
    lname = "swami"
  } ]
}

variable "map_list" {
  type = map(number)
  default = {
    "one" = 1
    "two" = 2
    "three" = 3
  }
}

#calculations
locals {
  mul = 2 * 8
  add = 2 + 2
  eq = 2 != 3

  #double the list
  double = [for num in var.num_list : num * 2]
  #odd no. only
  odd = [for num in var.num_list : num if num % 2 !=0]

  #To get only fname from person list
  fname = [for person in var.person_list: person.fname]
  
  #work with map
  map_info = [for key, value in var.map_list: value * 5]

  double_map = {for key, value in var.map_list : key => value * 2}
}
# output "output" {
#   value = local.eq
# }
# output "output" {
#   value = var.num_list
# }
# output "output" {
#   value = local.double
# }

# output "output" {
# value = local.odd
# }
# output "output" {
#   value = local.fname
# }
# output "output" {
#   value = local.map_info
# }
output "output" {
  value = local.double_map
}