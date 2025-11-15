# student-management-system

This repository contains the Student Management System application and tooling for infra and deployment.

Top-level layout (created):

student-management-system/
│
├── application/
│   ├── sms/                # existing Spring Boot module (kept)
│   ├── pom.xml             # parent multi-module pom
│   └── Dockerfile          # build/run Dockerfile for the sms module
│
├── terraform/             # starter Terraform files (placeholders)
│   ├── main.tf
   └── variables.tf
   
├── ansible/               # starter Ansible playbook and roles (placeholders)
│   ├── inventory.ini
│   └── playbook.yml
│
└── monitoring/            # monitoring scripts and configs (placeholders)

How to run the sms module locally (quick):

1. Build and run the sms module from `application/sms`:

```powershell
Set-Location 'C:\Projects\student-management-system\application\sms'
$env:SPRING_PROFILES_ACTIVE='local'
.\mvnw.cmd spring-boot:run -Dserver.port=8085
```

2. Or build artifact with Maven and run the jar:

```powershell
Set-Location 'C:\Projects\student-management-system\application\sms'
.\mvnw.cmd -DskipTests package
java -jar target\*.jar --spring.profiles.active=local --server.port=8085
```

Next steps: customize the Terraform, Ansible and monitoring files for your environment.

Terraform / Ansible quickstart (AWS)
1. Configure AWS credentials in your environment (AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY)

2. Initialize Terraform remote state (edit `terraform/backend.tf` with your S3 bucket and DynamoDB lock table), then:

```bash
cd terraform
terraform init
terraform apply -var "app_ami=ami-0123456789abcdef0" -var "ssh_key_name=my-key" -var "db_password=supersecret"
terraform output -json > ../terraform/terraform_outputs.json
```

3. Run Ansible with the dynamic inventory:

```bash
cd ..
ansible-playbook -i ansible/dynamic_inventory.py ansible/playbook.yml
```

Notes:
- Replace AMI and key names with appropriate values for your AWS account and region.
- The Ansible playbook will look for `terraform/terraform_outputs.json` to generate inventory groups `app` and `db`.
- The Ansible roles are intentionally minimal and require customization to match your OS (Ubuntu/Amazon Linux) and desired service account/security.
