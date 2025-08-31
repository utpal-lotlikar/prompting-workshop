# Prompting Workshop - Debugging Challenges

A comprehensive collection of debugging exercises designed to help developers practice identifying and fixing common bugs across multiple programming languages and technologies.

## 🎯 Workshop Overview

This workshop contains intentionally buggy code across four different technology stacks, providing hands-on experience with:

- **Code analysis and bug identification**
- **Security vulnerability detection** 
- **Performance optimization**
- **Error handling improvements**
- **Best practices implementation**

## 📁 Module Structure

### 🐍 Python Debugging (`python-debugging/`)
**Flask microservice with authentication and data processing bugs**

- **Focus**: Web API development, database operations, security
- **Technologies**: Flask, SQLite, Python 3.8+
- **Key Issues**: SQL injection, weak hashing, memory leaks, poor error handling
- **Setup**: `uv` or `pip` with virtual environment

### 📘 TypeScript Debugging (`typescript-debugging/`)
**Express.js microservice with similar functionality to Python module**

- **Focus**: Node.js API development, async operations, type safety
- **Technologies**: TypeScript, Express.js, PostgreSQL
- **Key Issues**: Database connection leaks, race conditions, weak validation
- **Setup**: npm with TypeScript compilation

### 🐚 Bash Debugging (`bash-debugging/`)
**DevOps automation scripts for deployment, backup, and monitoring**

- **Focus**: System administration, automation, reliability
- **Technologies**: Bash, Linux utilities, MySQL, systemctl
- **Key Issues**: Missing error handling, security vulnerabilities, resource management
- **Setup**: Unix/Linux environment with standard utilities

### 🏗️ Terraform Debugging (`terraform-debugging/`)
**Infrastructure as Code for AWS deployment**

- **Focus**: Cloud infrastructure, resource management, security
- **Technologies**: Terraform, AWS services
- **Key Issues**: Resource dependencies, security misconfigurations, state management
- **Setup**: Terraform CLI and AWS credentials

## 🚀 Quick Start

### Prerequisites
- **Python 3.8+** with uv or pip
- **Node.js 16+** with npm
- **Bash** (Linux/macOS/WSL)
- **Terraform** (optional, for infrastructure module)

### Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd prompting-workshop
   ```

2. **Choose a module to work on**
   ```bash
   # Python Flask API
   cd python-debugging
   uv venv && source .venv/bin/activate
   uv pip install -r requirements.txt
   python api_service.py
   
   # TypeScript Express API  
   cd typescript-debugging
   npm install
   npm run dev
   
   # Bash DevOps Scripts
   cd bash-debugging
   chmod +x *.sh
   ./deploy.sh myapp production v1.0.0
   
   # Terraform Infrastructure
   cd terraform-debugging
   terraform init
   terraform plan
   ```

3. **Read the module-specific CLAUDE.md** for detailed guidance on bugs and fixes

## 🎓 Learning Objectives

### Security
- Identify and fix SQL injection vulnerabilities
- Implement proper password hashing and validation
- Secure configuration management
- Input sanitization and validation

### Performance
- Fix memory leaks and resource management issues
- Optimize database connections and queries
- Improve error handling and recovery
- Implement proper logging and monitoring

### Reliability  
- Add comprehensive error handling
- Implement graceful failure modes
- Create atomic operations and rollback mechanisms
- Build robust retry logic and circuit breakers

### Best Practices
- Follow language-specific coding standards
- Implement proper testing strategies
- Create maintainable and readable code
- Document APIs and configurations

## 🔧 Development Tools

Each module includes modern development tooling:

- **Python**: black, flake8, mypy, pytest
- **TypeScript**: eslint, prettier, ts-node, jest
- **Bash**: shellcheck, bats-core
- **Terraform**: terraform fmt, terraform validate

## 📚 Module Documentation

Each module contains its own `CLAUDE.md` file with:
- Architecture overview and component descriptions
- Specific bug categories and common issues
- Development commands and setup instructions
- Line-by-line bug references with explanations
- Testing guidance and requirements

## 🎯 Success Criteria

For each module, aim to:

1. **Fix all syntax and logic errors**
2. **Eliminate security vulnerabilities**
3. **Improve error handling and validation**
4. **Optimize performance bottlenecks**
5. **Add proper logging and monitoring**
6. **Implement safety checks and validations**

## 🤝 Contributing

This is a workshop repository designed for learning. Each module contains intentionally buggy code that should be analyzed and fixed as part of the learning process.

## ⚠️ Important Notes

- **DO NOT use this code in production** - it contains intentional security vulnerabilities
- Scripts may require specific system configurations to run
- Some modules require external services (databases, mail servers)
- Always work in isolated environments when testing fixes

## 📄 License

MIT License - See individual modules for specific licensing information.

---

**Happy Debugging! 🐛➡️✨**