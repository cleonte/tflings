# design5: ask for little, give little

The *interface segregation* principle says that nobody should depend on things
it does not use. A module's interface is its variables and its outputs, and
every one of them is something a caller has to know about, provide or keep
working.

`modules/notify` has six required variables, but its one resource uses only
`name` and `env`. Every caller must still invent an `owner`, a `cost_center`, a
`region` and a `tier`. It also exports five outputs, and the root reads one. Each
extra output is a promise that the next change may break for someone.

Trim it:

- remove the variables the module does not use, and the arguments that pass them;
- remove the outputs nobody reads, `everything` first of all.

What is left is small enough to understand at a glance: `name` and `env` in, `id`
out.

Docs: https://developer.hashicorp.com/terraform/language/modules/develop/structure
