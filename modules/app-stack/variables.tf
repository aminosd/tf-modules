variable "project_id" {
    type=string
}

variable "region" {
    type=string
}

variable "subnet" {
    type=string
}

variable "env" {
    type=string
    validation {
        condition = contains(["prod", "nonprod"], var.env)
        error_message = "prod or nonprod"
    }
}

variable "buckets" {
    type = map(object({ versioning = optional(bool, false) }))
}