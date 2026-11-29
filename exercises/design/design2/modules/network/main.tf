variable "names" {
  type = list(string)
}

# TODO: the module knows its subnets by heart, so it is closed to the list it is
# given: "d" gets no subnet unless someone edits this file. Build one subnet for
# each name in var.names with a single resource, named "subnet".
resource "terraform_data" "subnet_a" {
  input = "a"
}

resource "terraform_data" "subnet_b" {
  input = "b"
}

resource "terraform_data" "subnet_c" {
  input = "c"
}
