# Terraform AWS 

Hands-on Infrastructure as Code projects built while learning Terraform.

## Projects
- 01-basics-s3-ec2: provider, variables, outputs, data sources, count, for_each, modules, depends_on, lifecycle

## How to run
    cd 01-basics-s3-ec2
    terraform init
    terraform plan
    terraform apply
    terraform destroy

## Notes
- AWS credentials come from `aws configure`. Nothing secret is stored in this repo.
- State files are ignored via .gitignore.
