variable "names" {
  type = list(string)
}

resource "terraform_data" "subnet" {
  for_each = toset(var.names)
  input    = each.key
}
