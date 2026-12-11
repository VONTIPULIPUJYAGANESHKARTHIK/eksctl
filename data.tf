data "aws_ami" "joindevops" {
  most_recent = true
  owners      = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# your laptop public IP as seen by AWS (avoid Cloudflare-fronted endpoints like icanhazip when behind WARP/proxy)
data "http" "my_public_ip" {
  url = "https://checkip.amazonaws.com"
}
