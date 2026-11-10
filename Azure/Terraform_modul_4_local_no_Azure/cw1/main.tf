variable "env" {
  type    = string
  default = "dev"
}

resource "local_file" "info" {
  filename = "${path.module}/out/info.txt"
  content  = "env=${var.env}"
}

output "plik" {
  value = local_file.info.filename
}
