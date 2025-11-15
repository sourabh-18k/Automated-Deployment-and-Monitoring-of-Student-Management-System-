variable "db_name" {
  type    = string
  default = "smsdb"
}

variable "db_username" {
  type    = string
  default = "smsuser"
}

variable "db_password" {
  type    = string
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "subnet_ids" {
  type = list(string)
}

resource "aws_db_subnet_group" "this" {
  name       = "sms-db-subnet-group"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "postgres" {
  identifier = "sms-postgres"
  engine     = "postgres"
  instance_class = var.db_instance_class
  name       = var.db_name
  username   = var.db_username
  password   = var.db_password
  allocated_storage = 20
  skip_final_snapshot = true
  db_subnet_group_name = aws_db_subnet_group.this.name
  publicly_accessible = false
  multi_az = false
  tags = { Name = "sms-postgres" }
}

output "rds_endpoint" {
  value = aws_db_instance.postgres.endpoint
}
