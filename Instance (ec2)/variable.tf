
# ============================================================
# OLD VARIABLES (COMMENTED OUT)
# ============================================================

# variable "instance_type" {
#   default = "t2.micro"
# }

# variable "ami_id" {
#   default = "ami-02254f23edf01d2b6"
# }

# variable "volume_size" {
#   default = 15
# }

# variable "volume_type" {
#   default = "gp3"
# }


# ============================================================
# NEW VARIABLES
# ============================================================

variable "ec2_instance_type" {
  default = "t3.micro"
  type    = string
}

variable "ec2_ami_id" {
  default = "ami-02254f23edf01d2b6"
  type    = string
}

variable "ec2_default_root_storage_size" {
  default = 25
  type    = number
}

variable "env" {
  default = "harish"
  type    = string
}
