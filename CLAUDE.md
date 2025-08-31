# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Structure

This is a debugging workshop repository with four distinct modules, each containing intentionally buggy code for learning purposes:

- **python-debugging/**: Flask microservice with authentication and data processing bugs
- **typescript-debugging/**: TypeScript microservice with similar functionality and bugs  
- **bash-debugging/**: DevOps automation scripts with deployment, backup, and monitoring issues
- **terraform-debugging/**: Infrastructure as Code with AWS deployment configuration problems

## Architecture Overview

Each module follows a similar pattern with three core components:
- **Main service file**: Primary application logic (`api_service.py`, `api-service.ts`, `deploy.sh`, `main.tf`)
- **Configuration**: Settings and environment management (`config.py`, `config.ts`, `variables.tf`)
- **Utilities**: Helper functions and shared logic (`utils.py`, `utils.ts`, `outputs.tf`)

## Common Bug Categories

The codebase contains intentional bugs across several categories:
- **Security vulnerabilities**: SQL injection, password exposure, debug mode in production
- **Error handling**: Poor exception handling, missing validation, silent failures
- **Resource management**: Memory leaks, connection pool exhaustion, unclosed connections
- **Concurrency issues**: Global variables with threading, race conditions
- **Infrastructure problems**: Resource dependencies, security group misconfigurations

## Working with This Codebase

### Running Python Code
```bash
cd python-debugging
python api_service.py
```

### Running TypeScript Code  
```bash
cd typescript-debugging
npm install  # if package.json exists
node api-service.ts  # or ts-node if available
```

### Running Bash Scripts
```bash
cd bash-debugging
./deploy.sh <app-name> <environment> <version>
./backup.sh
./monitor.sh
```

### Working with Terraform
```bash
cd terraform-debugging
terraform init
terraform plan
terraform apply
```

## Development Notes

- Each module's README.md contains specific problem descriptions and success criteria
- This is a learning repository - bugs are intentional and should be analyzed/fixed as exercises
- Focus areas include security, performance, error handling, and reliability improvements
- No package managers or build systems are configured - this is primarily for code analysis and debugging practice