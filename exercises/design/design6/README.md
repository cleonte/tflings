# design6: split a module without rebuilding it

> **Ticket.** A teammate split the root into `modules/network` and `modules/app`
> (the idea of `design1`) and the code reads well. But the resources already
> exist: they were built when they were still in the root module, as
> `terraform_data.network` and `terraform_data.app`. A plan now wants to destroy
> both and build them again inside the modules. A refactoring must not touch the
> infrastructure. Tell Terraform that the objects moved, for every state that
> has them.

```
tflings tf design6 plan
```

A `moved` block can point into a module:

```hcl
moved {
  from = terraform_data.network
  to   = module.network.terraform_data.this
}
```

Edit `main.tf`, apply, then check:

```
tflings run design6
```

Docs: https://developer.hashicorp.com/terraform/language/modules/develop/refactoring
