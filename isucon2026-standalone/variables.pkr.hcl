variable "ami_name" {
  type    = string
  default = "isucon2026-standalone-{{isotime \"20060102150405\"}}"
}

variable "ami_description" {
  type    = string
  default = ""
}

variable "ami_groups" {
  type    = list(string)
  default = []
}

variable "spot_instance_types" {
  type    = list(string)
  default = ["c5.xlarge", "c5a.xlarge", "c6i.xlarge", "c7i.xlarge", "m5.xlarge", "m6i.xlarge"]
}

variable "volume_size" {
  type    = number
  default = 40
}
