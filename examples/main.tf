provider "aws" {
    profile = "default"
    region = "eu-north-1"
}

module "publickey" {
    source = "git::https://github.com/terra-git/terramodule_key_pair.git"
    # source = "../public key" # local directory
    key_name = "hotstar"
    # store key.pub in teh folder from where u r calling the module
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

