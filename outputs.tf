output "id" {
    value = aws_key_pair.pubkey.id   
}

output "fingerprint" {
    value = aws_key_pair.pubkey.fingerprint
}

output "key_name" {
    value = aws_key_pair.pubkey.key_name
}