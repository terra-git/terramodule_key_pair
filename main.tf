

resource "aws_key_pair" "pubkey" {
    key_name = var.key_name
    #public_key = file("${path.module}/key.pub")
    public_key = var.public_key

}


output "id" {
    value = aws_key_pair.pubkey.id   
}

output "fingerprint" {
    value = aws_key_pair.pubkey.fingerprint
}

output "key_name" {
    value = aws_key_pair.pubkey.key_name
}