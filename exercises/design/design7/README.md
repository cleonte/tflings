# design7: one module, many callers

Inheritance lets one class build on another. Terraform has none, and its answer
is **composition**: one module, called several times with different inputs.

`modules/web`, `modules/api` and `modules/worker` are the same file with other
values. A fix in one has to be made in all three, and one of them will be missed.
Replace them with `modules/service`, which takes `name` and `port` as variables:

```hcl
module "web" {
  source = "./modules/service"
  name   = "web"
  port   = 80
}
```

Call it three times, with `web` on port 80, `api` on 8080 and `worker` on 9000,
and keep the same resources: each one is called `terraform_data.this` inside its
module. The old folders may stay, but no module may use them.

Docs: https://developer.hashicorp.com/terraform/language/modules/develop/composition
