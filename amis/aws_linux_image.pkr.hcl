# source "amazon-ebs" "ubuntu-image" {
#   ami_name = "${var.owner}-ubuntu-no-ssm-agent-{{timestamp}}"
#   region = "${var.aws_region}"
#   instance_type = var.aws_instance_type
# #   ami_groups = ["all"] # makes AMI public
#   tags = {
#     Name = "${var.owner}-ubuntu-no-ssm-agent"
#   }
#   source_ami_filter {
#       filters = {
#         virtualization-type = "hvm"
#         name = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
#         root-device-type = "ebs"
#       }
#       owners = ["099720109477"]
#       most_recent = true
#   }
#   communicator = "ssh"
#   ssh_username = "ubuntu"
# }

# build {
#   sources = [
#     "source.amazon-ebs.ubuntu-image"
#   ]

#   provisioner "shell" {
#     inline = [
#       "sleep 10",
#       "sudo snap remove amazon-ssm-agent"
#     ]
#   }

# }

source "amazon-ebs" "amazon-linux-image" {
  ami_name      = "${var.owner}-amazon-linux-no-ssm-agent-{{timestamp}}"
  region        = "${var.aws_region}"
  instance_type = var.aws_instance_type
  profile       = var.aws_profile

  tags = {
    Name = "${var.owner}-amazon-linux-no-ssm-agent"
  }
  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "al2023-ami-*x86_64"
      root-device-type    = "ebs"
    }
    owners      = ["137112412989"]
    most_recent = true
  }
  communicator = "ssh"
  ssh_username = "ec2-user"
}
build {
  sources = [
    "source.amazon-ebs.amazon-linux-image"
  ]

  provisioner "shell" {
    inline = [
      "sleep 10",
      "sudo systemctl stop amazon-ssm-agent || true",
      "sudo dnf remove -y amazon-ssm-agent || true"
    ]
  }
}