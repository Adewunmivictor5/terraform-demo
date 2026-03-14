resource "aws_key_pair" "debobo_terraform1" {
  key_name   = "debobo-terraform1"
  public_key = file("terraform-key.pub")
}
