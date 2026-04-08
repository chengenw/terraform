# Base image
FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    git \
    python3 \
    python3-pip \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# Install Terraform
ENV TERRAFORM_VERSION=1.6.6
RUN curl -fsSL https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip -o terraform.zip \
    && unzip terraform.zip \
    && mv terraform /usr/local/bin/ \
    && rm terraform.zip

# Install Google Cloud SDK (keyless method)
RUN curl -sSL https://sdk.cloud.google.com | bash

# Set PATH for gcloud
ENV PATH="/root/google-cloud-sdk/bin:$PATH"

# Set working directory
WORKDIR /workspace

# Start bash by default
CMD ["/bin/bash"]