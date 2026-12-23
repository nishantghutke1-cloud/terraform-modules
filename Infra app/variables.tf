variable "env"{
    description="This Environment "
    type= string
}

variable "bucket_name"{
    description="This bucket name "
    type= string
}

variable "ec2_ami_id" {
description ="This is ec2 ami id"
}


variable "volume_type" {
  description ="This is volume type"
  type = string
}

variable "instance_count"{
    description ="This is number of ec2 instance"
    type = number
}

variable "instance_type"{
  description ="This is instance type"
  type = string
}

variable "hash_key"{
  description ="This is hash key for dynamo db infra"
  type = string
}

variable "dynamo_bucket_name"{
  description ="This is dynamo bucket name infra"
  type = string
}