# design2: open for extension, closed for editing

The *open/closed* principle says that code should grow without being edited.
Terraform has no classes to extend, but a module can follow the idea: **new
things come in through its inputs**, and the module body stays as it is.

`modules/network` builds three subnets that it names itself. The root passes a
list of four names, and the fourth is ignored: to get it, you would have to open
the module and copy another resource, and so would everybody else who needs a
fifth. Make the module build one subnet for each name it is given:

```hcl
resource "terraform_data" "subnet" {
  for_each = toset(var.names)
  input    = each.key
}
```

After that, a new subnet is a new word in the list in the root, and no file of
the module changes. The check plans the configuration again with another list to
make sure the subnets follow it.

`dynamic` blocks do the same for nested blocks inside one resource.

Docs: https://developer.hashicorp.com/terraform/language/meta-arguments/for_each
