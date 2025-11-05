# Terraform Hello World with Nexus Repository Proxy

This project demonstrates using Terraform with providers proxied through a Nexus repository.

## Configuration

The project uses a Nexus repository at `schevireddy.dev.repo.saas.sonatype.dev` to proxy Terraform providers instead of downloading them directly from the Terraform Registry.

## Setup

### Option 1: Use local configuration (project-specific)

Set the Terraform CLI config file environment variable:

```bash
export TF_CLI_CONFIG_FILE="/Users/chevireddysraavan.kumarreddy/Desktop/terraform-hello-world/.terraformrc"
```

### Option 2: Use global configuration

Copy the `.terraformrc` file to your home directory:

```bash
cp .terraformrc ~/.terraformrc
```

## Usage

1. **Initialize Terraform** (downloads providers from Nexus):
   ```bash
   cd ~/Desktop/terraform-hello-world
   export TF_CLI_CONFIG_FILE="$(pwd)/.terraformrc"
   terraform init
   ```

2. **Plan the changes**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply
   ```

4. **Clean up**:
   ```bash
   terraform destroy
   ```

## Providers

- **null** (hashicorp/null) - Simple provider for demonstration
- **random** (hashicorp/random) - Generates random values, proxied through Nexus

## Security Note

The `.terraformrc` file contains authentication credentials. Make sure to add it to `.gitignore` if you're using version control.
