terraform {}

locals {
  value = "Hello World"
}

variable "string_list" {
  type = list(string)
  default = [ "server1", "server2", "server3" ]
}

output "output" {
#   value = upper(local.value)
# value = startswith(local.value, "Hello")
# value = split(" ", local.value)
# value = max(1, 2, 3, 4, 5)
# value = min(1, 2, 3, 4, 5)
#value = abs(-15.123)
#value = length(var.string_list)
#value = join(":", var.string_list)
value = contains(var.string_list, "server1")
}