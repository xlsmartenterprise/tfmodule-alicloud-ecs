variable "instance_name" {
  type        = string
  description = "The name of the ECS instance"
}

variable "instance_type" {
  type        = string
  description = "The type of instance to start"
}

variable "image_id" {
  type        = string
  description = "The Image to use for the instance"
}

variable "vswitch_id" {
  type        = string
  description = "The virtual switch ID to launch in VPC"
}

variable "system_disk_category" {
  type        = string
  description = "The category of the system disk. Valid values: cloud_efficiency, cloud_ssd, cloud_essd, ephemeral_ssd"
}

variable "system_disk_size" {
  type        = number
  description = "The size of the system disk, measured in GB. Value range: [20, 500]"
}

variable "security_group_ids" {
  type        = list(string)
  description = "A list of security group IDs to associate with"
}

variable "internet_max_bandwidth_out" {
  type        = number
  description = "Maximum outgoing bandwidth to the public network, measured in Mbps (Mega bit per second). Value range: [0, 100]"
}

variable "password" {
  type        = string
  description = "Password to an instance is a string of 8 to 30 characters"
  sensitive   = true
  default     = null
}

variable "key_name" {
  type        = string
  description = "The name of key pair that can login ECS instance successfully without password"
  default     = null
}

variable "instance_charge_type" {
  type        = string
  description = "The billing method of the instance. Valid values: PrePaid (Subscription), PostPaid (Pay-As-You-Go). Default is PostPaid"
}

variable "data_disks" {
  type = list(object({
    size                 = number
    category             = optional(string)
    delete_with_instance = optional(bool)
    encrypted            = optional(bool)
  }))
  description = "The list of data disks created with instance. Each data disk supports: size, category, encrypted, delete_with_instance"
  default     = []
}

variable "user_data" {
  type        = string
  description = "User-defined data to customize the startup behaviors of the ECS instance and to pass data into the ECS instance"
  default     = null
}

variable "allocate_public_ip" {
  type        = bool
  description = "Whether to allocate an EIP address to the instance"
}

variable "private_ip" {
  type        = string
  description = "The private IP address to assign to the instance's primary network interface. Must be within the CIDR block of the vSwitch"
  default     = null
}

variable "eip_bandwidth" {
  type        = number
  description = "The bandwidth of the EIP. Unit: Mbit/s. Valid values: 1 to 500"
  default     = 5
}

variable "eip_internet_charge_type" {
  type        = string
  description = "The metering method of the EIP. Valid values: PayByBandwidth, PayByTraffic. Default is PayByTraffic"
  default     = "PayByTraffic"
}

variable "eip_payment_type" {
  type        = string
  description = "The billing method of the EIP. Valid values: Subscription, PayAsYouGo. Default is PayAsYouGo"
  default     = "PayAsYouGo"
}

variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to the resource"
  default     = {}
}

# Additional variables for subscription support
variable "period" {
  type        = number
  description = "The duration that you will buy the instance (in months). Valid values: [1-9, 12, 24, 36, 48, 60]. Required when instance_charge_type is PrePaid"
  default     = 1
}

variable "period_unit" {
  type        = string
  description = "The unit of the period. Valid values: Month, Week. Default is Month. NOTE: When period is set to Week, period_unit can only be Week"
  default     = "Month"
}

variable "auto_renew_period" {
  type        = number
  description = "Auto renewal period of an instance, in the unit of month. Valid values: [1, 2, 3, 6, 12]. When setting to 0, auto renewal is disabled. Default is 0"
  default     = 0
}

variable "renewal_status" {
  type        = string
  description = "The automatic renewal status of the instance. Valid values: AutoRenewal, Normal, NotRenewal. Default is Normal"
  default     = "Normal"
}
