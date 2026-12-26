# ------------------------------------------------
# GCP Provider Details...
variable "gcp_svc_key" {}

variable "gcp_project_id" {}

variable "gcp_region" {}

variable "gcp_zone" {}
# ------------------------------------------------
# CREATE VPC NETWORK...
variable "vpc_name" {}
# ------------------------------------------------
# CREATE SUBNETS...
variable "web_subnet_name" {}

variable "web_subnet_region" {}

variable "app_subnet_name" {}

variable "app_subnet_region" {}

variable "web_subnet_cidr" {}

variable "app_subnet_cidr" {}
# ------------------------------------------------
# CREATE CLOUD ROUTER AND CLOUD NAT...
variable "cloud_router_name" {}

variable "cloud_nat_name" {}

# ------------------------------------------------
# CREATE COMPUTE ENGINE VM IN WEB_SUBNET...
variable "instance_type" {}

variable "image" {}

variable "size" {}

variable "web_instance_1" {}

variable "web_instance_1_zone" {}

variable "app_instance_1" {}

variable "app_instance_2" {}

variable "app_instance_1_zone" {}

variable "app_instance_2_zone" {}