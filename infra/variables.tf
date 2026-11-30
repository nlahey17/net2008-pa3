variable "report_port" {
  description = "Host port that publishes the containers port 80"
  type        = number
  default     = 8800
}

variable "student_id_last4" {
  description = "Last four digits of student ID for container labels"
  type        = string
}
