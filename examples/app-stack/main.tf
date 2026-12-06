module "app" {
    source = "../../modules/app-stack"
    project_id = "example"
    region = "europe-west1"
    env = "nonprod"
    subnet = "example"
    buckets = {raw = {}}
}