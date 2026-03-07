variable "instances" {
  type = list
  default = [
    "mongodb",
    "redis",
    "mysql",
    "rabbitmq",
    "catalogue",
    "user",
    "cart",
    "shipping",
    "payment",
    "frontend"
  ]
}

variable "zone_id" {
  default = "Z05589412ZZNFD99WYGU4"
}

variable "domain_name" {
  default = "sank2339.online"
}

