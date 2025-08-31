terraform {
  required_version = ">= 0.12"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Bug 1: Missing VPC, using default VPC without explicit declaration
resource "aws_security_group" "web_sg" {
  name_prefix = "web-sg"
  
  # Bug 2: Too permissive security rules
  ingress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  # Bug 3: Missing required tags
}

# Bug 4: Hardcoded AMI ID, will fail in different regions
resource "aws_instance" "web_servers" {
  count                  = var.instance_count
  ami                    = "ami-0c55b159cbfafe1d0"  # Hardcoded US-East-1 AMI
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  
  # Bug 5: No user_data for application setup
  # Bug 6: No key pair for SSH access
  # Bug 7: No subnet specified, will use default
  
  tags = {
    Name = "WebServer-${count.index + 1}"
    # Bug 8: Missing environment and project tags
  }
}

# Bug 9: Load balancer without proper health checks
resource "aws_lb" "web_lb" {
  name               = var.lb_name
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.web_sg.id]
  
  # Bug 10: No subnets specified - will fail
  # Bug 11: No availability zone distribution
  
  enable_deletion_protection = true  # Bug 12: Should be variable-controlled
}

resource "aws_lb_target_group" "web_tg" {
  name     = "web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.default.id  # Bug 13: data source not defined
  
  health_check {
    enabled             = true
    healthy_threshold   = 5  # Bug 14: Too high, will delay scaling
    path                = "/"
    timeout             = 10  # Bug 15: Too long
    unhealthy_threshold = 2
    matcher             = "200"
  }
}

# Bug 16: Target group attachment missing
resource "aws_lb_listener" "web_listener" {
  load_balancer_arn = aws_lb.web_lb.arn
  port              = "80"
  protocol          = "HTTP"
  
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web_tg.arn  # Bug 17: Wrong attribute name
  }
}

# Bug 18: Auto Scaling Group with circular dependency
resource "aws_autoscaling_group" "web_asg" {
  name                = "web-asg"
  vpc_zone_identifier = data.aws_subnets.default.ids  # Bug 19: data source not defined
  target_group_arns   = [aws_lb_target_group.web_tg.arn]
  health_check_type   = "ELB"
  health_check_grace_period = 300
  
  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity
  
  launch_template {
    id      = aws_launch_template.web_lt.id
    version = "$Latest"  # Bug 20: Should use $Default for production
  }
  
  # Bug 21: Missing lifecycle rules
  # Bug 22: No instance refresh configuration
}

resource "aws_launch_template" "web_lt" {
  name_prefix   = "web-lt"
  image_id      = "ami-0c55b159cbfafe1d0"  # Bug 23: Hardcoded again
  instance_type = var.instance_type
  
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  
  # Bug 24: No user_data for application deployment
  # Bug 25: No IAM instance profile
  # Bug 26: No key pair specified
  
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "WebServer-ASG"
      # Bug 27: Missing environment tags
    }
  }
}

# Bug 28: RDS without subnet group
resource "aws_db_instance" "web_db" {
  identifier     = "webdb"
  engine         = "mysql"
  engine_version = "5.7"  # Bug 29: Outdated version
  instance_class = "db.t2.micro"
  
  allocated_storage = 20
  storage_type     = "gp2"
  
  db_name  = var.db_name
  username = var.db_username
  password = var.db_password  # Bug 30: Plain text password in variables
  
  # Bug 31: No VPC security group
  # Bug 32: Publicly accessible by default
  # Bug 33: No backup configuration
  # Bug 34: No encryption
  
  skip_final_snapshot = true  # Bug 35: Dangerous for production
}