# backstage-self-service-platform
Home lab focused on building a self service infrastructure platform.

## Intent
The goal is to simulate something a company would build internally to make life easier for its software engineers while reducing the amount of manual work required from DevOps and Platform Engineering teams.
Think of it as building an internal portal where developers can request the resources they need, create applications, deploy software, and access documentation without having to manually coordinate every step with the infrastructure team.

### Problem being solved
Given a company has 15 software engineering teams.

A developer wants to build a new Python application.

The process normally looks like:
1. Contact DevOps to request a GitHub repository.
2. Ask for an ECR repository to store Docker images.
3. Request AWS infrastructure.
4. Ask someone to configure the CI/CD pipeline.
5. Request a Kubernetes namespace.
6. Ask DevOps to configure deployment permissions.
7. Find documentation explaining how everything works.
This creates bottlenecks.

The DevOps team becomes responsible for repeatedly fulfilling similar requests.

### How it is being solved

By leveraging Backstage which is an open-source framework for building internal developer portals (IDPs) that give teams a single, unified place to find, create, and manage software.
