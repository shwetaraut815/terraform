resource "aws_db_instance" "db" {
    engine = "mysql"
    instance_class = "db.t3.micro"
    allocated_storage = 20
    username = var.username
    password = var.pass
    publicly_accessible = false
}