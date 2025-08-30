terraform {
  backend "s3" {
    encrypt        = true
    region         = "eu-central-1"
    bucket         = "devops-infra-terraform-state"
    key            = "PagerDuty"
    dynamodb_table = "terraform-state-locks"
  }
  required_providers {
    pagerduty = {
      source  = "PagerDuty/pagerduty"
      version = "3.15.6"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "pagerduty" {
  token = data.aws_ssm_parameter.pagerduty_api_key.value
}

data "aws_ssm_parameter" "pagerduty_api_key" {
  name = "/pagerduty/general/api_key"
}
