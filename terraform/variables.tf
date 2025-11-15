variable "region" {
  description = "Cloud region"
  type        = string
  default     = "us-east-1"
}

variable "app_ami" {
  description = "AMI for application servers (Ubuntu/Amazon Linux)"
  type        = string
  default     = "ami-00000000"
}

variable "app_instance_type" {
  description = "EC2 instance type for application servers"
  type        = string
  default     = "t3.micro"
}

variable "ssh_key_name" {
  description = "SSH key pair name to attach to EC2 instances"
  type        = string
  default     = ""
}

variable "db_password" {
  description = "Password for RDS Postgres master user"
  type        = string
  default     = "changeme"
}
