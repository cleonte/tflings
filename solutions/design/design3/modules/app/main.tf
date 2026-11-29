variable "store_id" {
  type = string
}

resource "terraform_data" "this" {
  input = "app-on-${var.store_id}"
}
