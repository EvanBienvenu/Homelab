terraform {
  required_providers {
    incus = {
      source  = "lxc/incus"
      version = "~> 1.2"
    }
  }
}

provider "incus" {}

resource "incus_instance" "tofu_test" {
  name  = "tofu-test"
  image = "ubuntu-2604"
  type  = "container"

  config = {
    "limits.cpu"    = 1
    "limits.memory" = "512MiB"
  }

  wait_for {
    type = "ipv4"
    nic  = "eth0"
  }
}

output "tofu_test_ip" {
  value = incus_instance.tofu_test.ipv4_address
}
