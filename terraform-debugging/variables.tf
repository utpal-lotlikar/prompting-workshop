variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
  # Bug 1: No validation for allowed instance types
}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
  default     = 2
  # Bug 2: No validation for reasonable ranges
}

variable "lb_name" {
  description = "Load balancer name"
  type        = string
  # Bug 3: No default value, could cause deployment failure
  # Bug 4: No validation for naming conventions
}

variable "min_size" {
  description = "Minimum number of instances in ASG"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of instances in ASG"
  type        = number
  default     = 10
  # Bug 5: No validation that max >= min
}

variable "desired_capacity" {
  description = "Desired number of instances in ASG"
  type        = number
  default     = 3
  # Bug 6: No validation that desired is between min and max
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "webdb"
  # Bug 7: No validation for database naming rules
}

variable "db_username" {
  description = "Database username"  
  type        = string
  default     = "admin"
  # Bug 8: Using default admin username is security risk
}

# Bug 9: Password should be sensitive
variable "db_password" {
  description = "Database password"
  type        = string
  # Bug 10: No default, will require input without proper handling
}

# Bug 11: Missing environment variable
# Bug 12: Missing project/application name variables  
# Bug 13: Missing common tags variable