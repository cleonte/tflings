# I AM NOT DONE

# TODO: web, api and worker are three copies of the same module with other
# values. Write one module, modules/service, that takes name and port, and call
# it three times.
module "web" {
  source = "./modules/web"
}

module "api" {
  source = "./modules/api"
}

module "worker" {
  source = "./modules/worker"
}
