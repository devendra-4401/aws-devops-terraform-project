resource "aws_key_pair" "devops_key" {
  key_name   = "project4-devops-key"
  public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
}
