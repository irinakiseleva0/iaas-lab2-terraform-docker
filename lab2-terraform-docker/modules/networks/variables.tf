variable "project" {
  description = "Prefix of the network names."
  type        = string
}

variable "frontend_subnet" {
  description = "CIDR of the frontend network."
  type        = string
}

variable "backend_subnet" {
  description = "CIDR of the backend network (internal)."
  type        = string
}

variable "labels" {
  description = "Labels added to both networks."
  type        = map(string)
  default     = {}
}
