variable "region" {
  type    = string
  default = "us-east-1"
}

variable "profile" {
  type    = string
  default = ""
}

variable "instance_ids" {
  type = set(string)
  default = [
    "i-06e777f0be433aea9",
    "i-05fd5526693ea6c73"
  ]
}

variable "desired_state" {
  type    = string
  default = "stopped"

  validation {
    condition     = contains(["running", "stopped"], var.desired_state)
    error_message = "desired_state must be running or stopped."
  }
}
