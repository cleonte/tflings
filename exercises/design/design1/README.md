# design1: one module, one job

Terraform has no classes and no inheritance, so object-oriented rules such as
SOLID do not apply to it word for word. The ideas behind them still do, and the
unit you apply them to is the **module**. The first is the *single
responsibility* principle: a module should have one reason to change.

The root module of this exercise builds a network, a database and an app in one
file. Changing the app means touching the file that also holds the network, and
nothing can be reused or tested alone. Split it:

```
main.tf               calls the three modules and exports app_name
modules/network/      variable "name"            output "name"
modules/database/     variable "network_name"    output "name"
modules/app/          variable "database_name"   output "name"
```

Each module takes what it needs as **variables** and shows what others may use
as **outputs**; it never reads the files of its caller. The root wires them:
`network_name = module.network.name`.

The resources keep the same names and inputs, so a plan of the finished
configuration builds the same three objects, now at `module.network...`,
`module.database...` and `module.app...`.

Docs: https://developer.hashicorp.com/terraform/language/modules/develop
