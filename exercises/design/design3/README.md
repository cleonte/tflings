# design3: depend on an input, not on a choice

The *dependency inversion* principle says that code should depend on an
abstraction it is given, not on the concrete thing it picked for itself. In
Terraform the abstraction is a module's **variables** and **outputs**.

`modules/app` needs a store, and it builds one itself by calling
`../disk-store`. To use any other store you have to edit the app. Turn it
around:

1. `modules/app` loses its `module "store"` block and gets a variable
   `store_id`; it reads that instead of `module.store.id`.
2. The root builds the store and passes it in:

```hcl
module "store" {
  source = "./modules/memory-store"
  name   = var.name
}

module "app" {
  source   = "./modules/app"
  store_id = module.store.id
}
```

`memory-store` and `disk-store` have the same variable (`name`) and the same
output (`id`), so either can stand in for the other and the app does not change.
That is the *Liskov* idea: swapping an implementation must not break the caller.
Here the root uses `memory-store`.

Docs: https://developer.hashicorp.com/terraform/language/modules/develop/composition
