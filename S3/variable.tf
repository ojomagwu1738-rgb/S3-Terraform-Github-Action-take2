variable "bucket" {
    type = string
    default = "oj-test-bucket-take2"
  
}

variable "region" {
    type = string
    default = "us-east-1"
  
}

variable "Environment" {
    type = string
    validation {
        condition     = contains(["dev", "prod"], var.environment)
        error_message = "environment must be either dev or pro."
  }
}
  