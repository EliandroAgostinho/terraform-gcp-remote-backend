gcloud auth list
gcloud config list project
cat <<'EOF' > ~/.customize_environment
# Set up HashiCorp repository and install Terraform
wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install -y terraform
EOF

bash ~/.customize_environment
terraform --version
touch main.tf
gcloud config list --format 'value(core.project)'
provider "google" {
}
resource "google_storage_bucket" "test-bucket-for-state" {
}
terraform init
terraform apply
terraform show
terraform init -migrate-state
terraform refresh
terraform init -migrate-state
terraform apply
terraform destroy
nano .gitignore
.terraform/
terraform.tfstate
terraform.tfstate.backup
*.tfvars
git init
