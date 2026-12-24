# Java Maven CI/CD Pipeline with Docker, GitHub Actions and AWS ECR

## Project Overview

This project demonstrates an automated CI pipeline using GitHub Actions to build a Java Maven application, create a Docker image, and push it to Amazon Elastic Container Registry (ECR).

The Docker image is then pulled manually onto an AWS EC2 Ubuntu instance and executed using Docker.

## Architecture

GitHub Repository → GitHub Actions → Maven Build → Docker Build → AWS ECR → AWS EC2 → Docker Container

```mermaid
flowchart LR
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Maven Build]
    D --> E[Docker Build]
    E --> F[Amazon ECR]
    F --> G[Ubuntu EC2]
    G --> H[Docker Container]
    H --> I[Hello World Output] ```

## Technologies Used

- Java 8
- Apache Maven
- Git & GitHub
- GitHub Actions
- Docker
- AWS EC2
- Amazon ECR
- AWS IAM
- OpenID Connect (OIDC)
- Ubuntu Linux
- AWS CLI

## Implementation Steps

### 1. Java Maven Application
- Created a Java application using Maven.
- Configured the Maven build.
- Successfully generated the application JAR.

### 2. Docker Containerization
- Created a multi-stage Dockerfile.
- Used Maven to build the Java application inside Docker.
- Created a lightweight runtime image using Eclipse Temurin Java 8.
- Verified the Docker image locally through successful execution.

### 3. GitHub Actions CI Pipeline
- Created a GitHub Actions workflow at `.github/workflows/maven.yml`.
- Automated Maven build execution on every push to the main branch.
- Integrated Docker Buildx to build the Docker image.
- Configured the workflow to push the image to Amazon ECR.

### 4. AWS OIDC Authentication
- Created a GitHub Actions OIDC identity provider in AWS IAM.
- Created an IAM role named `GitHubActions-ECR-Push-Role`.
- Configured the trust relationship for the GitHub repository.
- Attached an ECR push policy with required permissions.
- Avoided storing long-term AWS access keys in GitHub.

### 5. Amazon ECR
- Created a private ECR repository named `devops-java-app`.
- Successfully pushed the Docker image with the `latest` tag.
- Verified the image in the AWS ECR console.

### 6. EC2 Deployment
- Launched an Ubuntu EC2 instance.
- Installed Docker and AWS CLI.
- Created and attached an EC2 IAM role named `EC2-ECR-Pull-Role`.
- Authenticated with Amazon ECR using the IAM role.
- Pulled the Docker image from ECR.
- Executed the Java application inside a Docker container.

## Application Output

```text
Hello World!
```

The container exited with status code `0`, confirming successful execution.

## Security Best Practices

- Used GitHub OIDC instead of storing long-term AWS credentials.
- Applied IAM permissions for ECR image push and pull operations.
- Used an EC2 IAM role to access AWS services.
- Restricted GitHub role trust to the intended repository and branch.

## Project Outcome

- Successfully built and packaged the Java application using Maven.
- Automated Docker image creation and publishing to Amazon ECR using GitHub Actions.
- Configured secure AWS authentication using GitHub OIDC and IAM roles.
- Successfully pulled and executed the Docker image on an Ubuntu EC2 instance.
- Verified successful application execution with `Hello World!` output.
- EC2 deployment was performed manually; CI build and ECR image publishing were automated.

**Note:** CI image publishing is automated. EC2 deployment is currently a manual process and can be automated in a future enhancement.

## Future Enhancements

- Automate EC2 deployment after successful image publishing.
- Implement Terraform for AWS infrastructure provisioning.
- Add Docker image scanning.
- Integrate monitoring using Prometheus and Grafana.
- Improve the pipeline with deployment notifications.

## Author

GitHub: https://github.com/ZII19
