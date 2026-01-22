# tfmodule-alicloud-ecs

Terraform module for deploying Elastic Compute Service (ECS) instances on Alibaba Cloud with support for flexible configurations including data disks, EIP allocation, and both subscription and pay-as-you-go billing models.

## Features

- **Flexible Instance Configuration**: Support for various instance types, images, and system disk configurations
- **Data Disk Management**: Dynamic data disk attachment with customizable size, category, and encryption
- **Network Configuration**: VPC integration with vSwitch and security group support, optional private IP assignment
- **EIP Support**: Optional Elastic IP allocation and association with configurable bandwidth and billing
- **Multiple Billing Models**: Support for both PrePaid (Subscription) and PostPaid (Pay-As-You-Go) instances
- **Auto-Renewal**: Configurable auto-renewal settings for subscription instances
- **Authentication Options**: Support for both password and SSH key pair authentication
- **Tagging Support**: Resource tagging for better organization and cost tracking

## Usage

### Basic Example (Pay-As-You-Go)
```hcl
module "ecs" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-ecs"

  instance_name              = "web-server-01"
  instance_type              = "ecs.g6.large"
  image_id                   = "ubuntu_20_04_x64_20G_alibase_20210420.vhd"
  vswitch_id                 = "vsw-abc12345"
  security_group_ids         = ["sg-abc12345"]
  system_disk_category       = "cloud_essd"
  system_disk_size           = 40
  internet_max_bandwidth_out = 0
  instance_charge_type       = "PostPaid"
  allocate_public_ip         = false
  password                   = "YourPassword123!"
}
```

### Production Example with Subscription and Data Disks
```hcl
module "ecs_production" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-ecs"

  instance_name              = "prod-app-server"
  instance_type              = "ecs.c6.xlarge"
  image_id                   = "centos_7_9_x64_20G_alibase_20210318.vhd"
  vswitch_id                 = "vsw-production"
  system_disk_category       = "cloud_essd"
  system_disk_size           = 100
  security_group_ids         = ["sg-prod-app"]
  internet_max_bandwidth_out = 0
  instance_charge_type       = "PrePaid"
  
  # Subscription Settings
  period             = 12
  period_unit        = "Month"
  auto_renew_period  = 12
  renewal_status     = "AutoRenewal"
  
  # Data Disks
  data_disks = [
    {
      size                 = 200
      category             = "cloud_essd"
      encrypted            = true
      delete_with_instance = true
    },
    {
      size                 = 500
      category             = "cloud_essd"
      encrypted            = true
      delete_with_instance = true
    }
  ]
  
  # Network Configuration
  private_ip         = "172.16.0.10"
  
  # EIP with Bandwidth Billing
  allocate_public_ip       = true
  eip_bandwidth            = 10
  eip_internet_charge_type = "PayByBandwidth"
  eip_payment_type         = "PayAsYouGo"

  # Authentication
  password = var.instance_password
  
  # Tags
  tags = {
    Environment = "Production"
    Application = "WebApp"
    ManagedBy   = "Terraform"
  }
}
```
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| instance_name | The name of the ECS instance | `string` | n/a | yes |
| instance_type | The type of instance to start | `string` | n/a | yes |
| image_id | The Image to use for the instance | `string` | n/a | yes |
| vswitch_id | The virtual switch ID to launch in VPC | `string` | n/a | yes |
| system_disk_category | The category of the system disk. Valid values: cloud_efficiency, cloud_ssd, cloud_essd, ephemeral_ssd | `string` | n/a | yes |
| system_disk_size | The size of the system disk, measured in GB. Value range: [20, 500] | `number` | n/a | yes |
| security_group_ids | A list of security group IDs to associate with | `list(string)` | n/a | yes |
| internet_max_bandwidth_out | Maximum outgoing bandwidth to the public network, measured in Mbps. Value range: [0, 100] | `number` | n/a | yes |
| instance_charge_type | The billing method of the instance. Valid values: PrePaid (Subscription), PostPaid (Pay-As-You-Go) | `string` | n/a | yes |
| allocate_public_ip | Whether to allocate an EIP address to the instance | `bool` | n/a | yes |
| password | Password to an instance is a string of 8 to 30 characters | `string` | `null` | no |
| key_name | The name of key pair that can login ECS instance successfully without password | `string` | `null` | no |
| data_disks | The list of data disks created with instance. Each data disk supports: size, category, encrypted, delete_with_instance | `list(object)` | `[]` | no |
| user_data | User-defined data to customize the startup behaviors of the ECS instance | `string` | `null` | no |
| private_ip | The private IP address to assign to the instance's primary network interface | `string` | `null` | no |
| eip_bandwidth | The bandwidth of the EIP. Unit: Mbit/s. Valid values: 1 to 500 | `number` | `5` | no |
| eip_internet_charge_type | The metering method of the EIP. Valid values: PayByBandwidth, PayByTraffic | `string` | `"PayByTraffic"` | no |
| eip_payment_type | The billing method of the EIP. Valid values: Subscription, PayAsYouGo | `string` | `"PayAsYouGo"` | no |
| tags | A mapping of tags to assign to the resource | `map(string)` | `{}` | no |
| period | The duration that you will buy the instance (in months). Valid values: [1-9, 12, 24, 36, 48, 60]. Required when instance_charge_type is PrePaid | `number` | `1` | no |
| period_unit | The unit of the period. Valid values: Month, Week | `string` | `"Month"` | no |
| auto_renew_period | Auto renewal period of an instance, in the unit of month. Valid values: [1, 2, 3, 6, 12]. When setting to 0, auto renewal is disabled | `number` | `0` | no |
| renewal_status | The automatic renewal status of the instance. Valid values: AutoRenewal, Normal, NotRenewal | `string` | `"Normal"` | no |

## Outputs

| Name | Description |
|------|-------------|
| instance_id | The ID of the ECS instance |
| private_ip | The private IP address of the instance |
| public_ip | The public IP address (EIP) of the instance, null if EIP is not allocated |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| alicloud | >= 1.210.0 |

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.