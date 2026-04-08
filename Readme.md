# Terraform GCP Practice 🚀

Use Terraform to provision and manage resources on Google Cloud Platform (GCP).

The goal of this project is to understand infrastructure-as-code (IaC) concepts by creating and destroying cloud resources such as Google Cloud Storage buckets and BigQuery datasets.


## What This Project Does

Using Terraform, this project:

* Creates a **Google Cloud Storage (GCS) bucket**
* Creates a **BigQuery dataset**
* Destroys all resources cleanly when no longer needed


## Key Concepts Practiced

* Terraform providers
* Resource creation and lifecycle
* Variables and locals
## 📁 Project Structure

```
.
├── terraform_basic/
│   ├── main.tf
│   └── ...
├── terraform_with-variables/
│   ├── main.tf
│   ├── variables.tf
│   ├── locals.tf
│   └── ...
└── README.md
```

### 🔹 `terraform_basic/`

* Simple Terraform configuration
* Hardcoded values
* Good for understanding the fundamentals

### 🔹 `terraform_with-variables/`

* Uses variables and locals for flexibility
* Demonstrates better Terraform practices
* Easier to reuse and customize

---

### 💡 Notes
* Replace the project id with your GCP project id.

* Bucket names must be globally unique

## 🐳 Running with Docker
First, replace `<your-gcp-project_id>` with your real gcp project id.

Create a Docker image which contains both terraform and gcloud:
```
docker build -t terraform-gcloud .
```
Run the container:
- on Linux
```
docker run --rm -it -v $(pwd):/workspace -w /workspace terraform-gcloud bash
```
- on Windows 11
```
docker run --rm -it `
 -v ${PWD}:/workspace `
 -v $HOME/.config/gcloud:/root/.config/gcloud `
 -w /workspace `
    terraform-gcloud bash
```
## GCP login
```
gcloud auth application-default login
```
## Terraform basics
```
cd terraform_basic

# terraform commands
terraform init
terraform plan
terraform apply

# To destroy resources:
terraform destroy
```
## Terraform with variables
```
cd terraform_with_variables

# terraform commands
terraform init
terraform plan
terraform apply
terraform destroy
```

## 🚀 Future Improvements

* Add Terraform modules
* Remote state (e.g., GCS backend)
* CI/CD integration
* Environment separation (dev/prod)