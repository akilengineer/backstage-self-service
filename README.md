# Backstage Self Service Platform
Home lab focused on building a self service infrastructure platform.

## Intent
The goal is to simulate something a company would build internally to make life easier for its software engineers while reducing the amount of manual work required from DevOps and Platform Engineering teams.
Think of it as building an internal portal where developers can request the resources they need, create applications, deploy software, and access documentation without having to manually coordinate every step with the infrastructure team.

## Repository Architecture

This project is part of a small, modular infrastructure ecosystem consisting of three repositories. Each repository has a clearly defined responsibility, allowing shared infrastructure, reusable Terraform components, and application deployments to remain independently managed.

### Repository Responsibilities

| Repository | Responsibility |
|---|---|
| `platform-foundation` | Establishes shared AWS infrastructure, Terraform state management, GitHub Actions OIDC authentication, IAM deployment roles, and foundational security controls. |
| `terraform-modules` | Contains reusable Terraform modules that standardize AWS resource provisioning across projects. |
| `RockPaperScissors` | Contains application source code, application-specific Terraform configurations, and CI/CD workflows that consume the shared infrastructure and Terraform modules. |

### How the Repositories Work Together

#### 1. platform-foundation — Shared Infrastructure

The `platform-foundation` repository establishes the foundational AWS resources required by other projects.

Responsibilities include:

- Creating and managing the centralized Terraform state S3 bucket.
- Configuring GitHub Actions OIDC authentication with AWS.
- Managing IAM roles and trust policies for GitHub Actions deployments.
- Providing permissions for Terraform state access and infrastructure provisioning.
- Establishing foundational security and cost-management controls.

This repository provides the shared infrastructure foundation without requiring each application repository to recreate account-level resources.

#### 2. terraform-modules — Reusable Infrastructure

The `terraform-modules` repository contains reusable Terraform modules for provisioning AWS infrastructure.

Instead of duplicating resource definitions across application repositories, projects can reference versioned modules and supply their own configuration variables.

For example, an application can consume reusable modules for:

- S3 buckets
- CloudFront distributions
- IAM roles and policies
- Networking resources

This promotes consistency, maintainability, and reuse across infrastructure projects.

#### 3. RockPaperScissors — Application Infrastructure and Deployment

The `RockPaperScissors` repository contains the application and its application-specific infrastructure configuration.

It consumes modules from `terraform-modules` and uses the shared deployment foundation established by `platform-foundation`.

Its responsibilities include:

- Maintaining application source code.
- Defining application-specific infrastructure using Terraform.
- Referencing reusable Terraform modules.
- Running CI/CD workflows to validate, plan, and apply infrastructure changes.
- Building and deploying application updates.

### Deployment Relationship

The overall relationship follows this sequence:

1. `platform-foundation` establishes the shared AWS foundation and GitHub Actions authentication.
2. `terraform-modules` provides reusable infrastructure components.
3. `RockPaperScissors` references the shared modules and defines its application infrastructure.
4. GitHub Actions authenticates to AWS using the OIDC configuration established by `platform-foundation`.
5. Terraform initializes the appropriate state key in the centralized S3 backend.
6. Terraform validates, plans, and applies the application infrastructure.
7. Application CI/CD handles application build and deployment.

### Design Principles

The three-repository architecture follows several infrastructure design principles:

- **Separation of concerns:** Shared account-level infrastructure, reusable modules, and application-specific infrastructure are maintained independently.
- **Reusability:** Terraform modules can be consumed by multiple application repositories.
- **Security:** GitHub Actions uses OIDC-based authentication rather than long-lived AWS access keys.
- **State isolation:** A centralized state bucket can maintain separate state keys for different Terraform configurations.
- **Modularity:** Changes to shared infrastructure, reusable modules, and application infrastructure can be managed independently.
- **Cost efficiency:** Shared foundational resources avoid unnecessary duplication across projects.


### In Use

https://github.com/user-attachments/assets/ccaee720-a407-48ac-87eb-f800219d8282







