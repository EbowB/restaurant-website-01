# Restaurant Website – Docker & AWS CI/CD Automation

## Project Overview

This project demonstrates the containerization and automated deployment of a static restaurant website using Docker, AWS, and GitHub Actions.

The application is packaged into a lightweight Nginx Docker image, published to a private Amazon Elastic Container Registry (ECR), and deployed to an Ubuntu EC2 instance through AWS Systems Manager (SSM).

The deployment pipeline uses GitHub Actions with OpenID Connect (OIDC) authentication, eliminating the need to store long-lived AWS access keys in GitHub.

## Architecture

**[View Interactive AWS CI/CD Architecture Diagram](https://ebowb.github.io/restaurant-website-docker-cicd/architecture.html)**

### Deployment Workflow

1. Developer pushes application changes to the GitHub repository.
2. GitHub Actions starts the CI/CD workflow.
3. GitHub authenticates to AWS using OIDC.
4. Docker builds the application image using the Nginx Alpine base image.
5. The image is tagged with the Git commit SHA and pushed to private Amazon ECR.
6. GitHub Actions invokes AWS Systems Manager Run Command.
7. The EC2 instance authenticates to ECR and pulls the new image.
8. The existing application container is replaced with the updated version.
9. The deployment process verifies that the new Docker container is running.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | AWS |
| Compute | Amazon EC2, Ubuntu 24.04 |
| Containerization | Docker, Nginx |
| Container Registry | Amazon ECR |
| CI/CD | GitHub Actions |
| Authentication | GitHub OIDC, AWS IAM |
| Deployment Automation | AWS Systems Manager |
| Version Control | Git, GitHub |

## AWS Infrastructure

The project uses the following AWS components:

- **Amazon EC2:** Hosts the Dockerized restaurant website.
- **Amazon ECR:** Stores private Docker images.
- **AWS Systems Manager:** Executes remote deployment commands on EC2 without requiring SSH-based deployment.
- **AWS IAM:** Controls access between GitHub Actions, ECR, EC2, and Systems Manager.
- **GitHub OIDC:** Establishes short-lived AWS authentication for GitHub Actions.

## CI/CD Implementation

The GitHub Actions workflow is located at:

`.github/workflows/build-push-ecr.yml`

The pipeline performs two main stages:

**1. Build and Push**
- Checks out the application source code.
- Authenticates to AWS through OIDC.
- Logs in to Amazon ECR.
- Builds the Docker image.
- Tags the image using the Git commit SHA.
- Pushes the image to the private ECR repository.

**2. Deploy to EC2**
- Authenticates to AWS through OIDC.
- Sends deployment commands using AWS Systems Manager.
- Pulls the latest target image from ECR.
- Replaces the running application container.
- Verifies successful container execution.

## Security Considerations

Security was incorporated into the deployment architecture:

- Used GitHub OIDC instead of storing long-lived AWS access keys.
- Restricted IAM permissions to the required deployment and registry operations.
- Used a private Amazon ECR repository for image storage.
- Assigned EC2 an IAM instance role for AWS service access.
- Used AWS Systems Manager instead of relying on SSH for automated deployment.
- Applied repository and branch restrictions in the GitHub OIDC trust policy.

## Docker Configuration

The application uses a lightweight Nginx Alpine image.

```dockerfile
FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY . /usr/share/nginx/html/

EXPOSE 80
```

The container runs Nginx and exposes port 80, mapped to port 80 on the EC2 host.

## Repository Structure

## Repository Structure

```text
restaurant-website-docker-cicd/
│
├── .github/
│   └── workflows/
│       └── build-push-ecr.yml
│
├── css/
├── docs/
│   ├── architecture.html
│   └── index.html
├── fonts/
├── images/
├── js/
│
├── .dockerignore
├── Dockerfile
├── about.html
├── book.html
├── index.html
└── menu.html
```

- `.github/workflows/`: GitHub Actions CI/CD automation.
- `css/`, `js/`, `images/`, `fonts/`: Website assets.
- `docs/`: Interactive AWS architecture diagram and GitHub Pages entry point.
- `Dockerfile`: Defines the Nginx-based container image.
- `.dockerignore`: Excludes unnecessary files from the Docker build context.
- HTML files: Restaurant website pages.

## Project Results

- Successfully containerized and deployed the restaurant website to AWS EC2.
- Implemented automated Docker image builds and publishing to private Amazon ECR.
- Established secure GitHub-to-AWS authentication using OIDC.
- Automated remote deployments using AWS Systems Manager.
- Implemented deployment verification within the GitHub Actions workflow.
- Successfully executed the end-to-end CI/CD pipeline.

## Screenshots

The following screenshots will document the implementation:

## 1. Restaurant website running in the browser.

<img width="1894" height="946" alt="image" src="https://github.com/user-attachments/assets/0a0338a9-a25d-4cf1-86b5-ad69270fc6e0" />

<img width="843" height="663" alt="image" src="https://github.com/user-attachments/assets/e160b683-e44d-4d4a-8f6f-9c149781f05a" />

## 2. Successful GitHub Actions CI/CD execution.

<img width="1893" height="559" alt="image" src="https://github.com/user-attachments/assets/3900a2bc-54a2-4e30-b4cd-37891b3897aa" />

<img width="940" height="415" alt="image" src="https://github.com/user-attachments/assets/b5c10c78-32b7-4a50-b46a-07e4682b93ba" />

<img width="947" height="326" alt="image" src="https://github.com/user-attachments/assets/3ff4db73-ab61-4678-86c0-b9616cf677fd" />

## 3. Docker image published in Amazon ECR.

<img width="955" height="286" alt="image" src="https://github.com/user-attachments/assets/1430f66e-0445-4d5d-8e09-a102081ea74f" />

<img width="952" height="358" alt="image" src="https://github.com/user-attachments/assets/63ba8383-e0e4-4821-99ca-a8edfd3fa84b" />

<img width="944" height="453" alt="image" src="https://github.com/user-attachments/assets/1778b7d8-7208-414a-8872-ea9cd793f90f" />

## 4. Running Docker container on the EC2 instance.

<img width="1894" height="342" alt="image" src="https://github.com/user-attachments/assets/fc01aa4c-582e-4e83-aa6d-d64132df070e" />

## 5. Interactive AWS deployment architecture.

<img width="1561" height="682" alt="image" src="https://github.com/user-attachments/assets/1340a88f-7386-401b-92fa-d0473e281d8e" />

## Skills Demonstrated

AWS Cloud Infrastructure | Docker | Linux Administration | Amazon ECR | Amazon EC2 | GitHub Actions | CI/CD Automation | AWS IAM | OIDC Authentication | AWS Systems Manager | Infrastructure Security | Deployment Automation

---

## Conclusion

This project demonstrates an end-to-end container deployment workflow using AWS and GitHub Actions. It combines containerization, secure cloud authentication, private image management, remote deployment automation, and deployment verification into a repeatable CI/CD process.

# Author: Ebow Biney
