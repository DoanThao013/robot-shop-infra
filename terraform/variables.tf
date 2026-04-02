variable "project_id" {
  type = string
}
variable "region" {
  type    = string
  default = "asia-southeast1"
}
variable "project_name" {
  type    = string
  default = "robot-shop"
}
variable "db_password" {
  type      = string
  sensitive = true
}
variable "zone" {
  type    = string
  default = "asia-southeast1-b"
}
