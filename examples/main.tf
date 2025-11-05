provider "aws" {
    profile = "default"
    region = "eu-north-1"
}

module "publickey" {
    source = "..\\public key"
    key_name = "hotstar"
    public_key = file("${path.module}/key.pub")
    
}

output "fingerprint" {
    value = module.publickey.fingerprint
}

output "id" {
    value = module.publickey.id
}

output "key_name" {
    value = module.publickey.key_name
    }