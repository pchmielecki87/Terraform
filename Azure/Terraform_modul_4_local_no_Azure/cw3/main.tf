variable "env" { type = string }
variable "port" { type = number }

resource "local_file" "cfg" {
  filename = "${path.module}/out/${var.env}.txt"
  content  = "env=${var.env} port=${var.port}"
}
