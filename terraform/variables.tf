variable "location" {
  type    = string
  default = "westeurope"
}

variable "resource_group_name" {
  type    = string
  default = "rg-learningsteps-evolution"
}

variable "prefix" {
  type        = string
  default     = "learningsteps"
  description = "Namenspraefix fuer die Ressourcen"
}
