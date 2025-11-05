

resource "aws_key_pair" "pubkey" {
    key_name = var.key_name
    #public_key = file("${path.module}/key.pub")
    public_key = var.public_key

}


