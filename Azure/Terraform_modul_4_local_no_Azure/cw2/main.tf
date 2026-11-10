locals {
  services = {
    web = 8080
    api = 9090
    db  = 5432
  }
}

resource "local_file" "svc" {
  for_each = local.services
  filename = "${path.module}/out/${each.key}.txt"
  content  = "port=${each.value}"
}

output "pliki" {
  value = [for f in local_file.svc : f.filename]
}
