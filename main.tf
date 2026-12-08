resource "tls_private_key" "lightsail_key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}


resource "aws_lightsail_key_pair" "lightsail_key" {
  name       = "lamp"
  public_key = tls_private_key.lightsail_key.public_key_openssh
}

resource "local_file" "ssh_key" {
  filename = "lamp.pem"
  content  = tls_private_key.lightsail_key.private_key_pem
}

resource "aws_lightsail_instance" "server1" {
  name              = "lamp-server"
  blueprint_id      = "centos_stream_9"
  bundle_id         = "medium_1_0"
  availability_zone = "us-east-1a"
  key_pair_name     = "lamp"

}