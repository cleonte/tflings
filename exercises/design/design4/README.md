# design4: a replacement must keep the contract

The *Liskov substitution* principle says that if you swap one implementation for
another, the code that uses it must not notice. For modules, the contract is the
**variables** a module asks for and the **outputs** it gives back: same names,
same types.

`modules/store-a` and `modules/store-b` are two stores meant to be
interchangeable. The contract is:

| | name | type |
|---|---|---|
| variable | `name` | `string` |
| output | `id` | `string` |

`store-a` keeps it. `store-b` does not, so the root cannot use it without being
changed. Do not change the root: it was written against the contract. Fix
`modules/store-b` so that it keeps the contract, and the root works with either
store.

The check plans the root again with another name, and reads the root to make
sure it still uses `store-b` the same way.

Docs: https://developer.hashicorp.com/terraform/language/modules/develop/composition
