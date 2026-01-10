# BizflyCloud VPC module

This module help create a VPC Network on BizflyCloud 

## Usage

```hcl
module "a_bucket" {
  source  = "tofu-modules/vpc/bizflycloud"
  version = "~>0.1.0"

  name        = "name-of-a-vpc"
  description = "The VPC network for something"
  cidr        = "10.10.0.0/24
  create_igw  = true
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~>1.10 |
| <a name="requirement_bizflycloud"></a> [bizflycloud](#requirement\_bizflycloud) | ~>0.3.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_bizflycloud"></a> [bizflycloud](#provider\_bizflycloud) | ~>0.3.5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [bizflycloud_internet_gateway.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/internet_gateway) | resource |
| [bizflycloud_vpc_network.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/vpc_network) | resource |
| [bizflycloud_vpc_network.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/data-sources/vpc_network) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | (Required) The name of VPC Network. | `string` | n/a | yes |
| <a name="input_cidr"></a> [cidr](#input\_cidr) | (Optional) CIDR Block: IPv4 or IPv6 CIDR. | `string` | `null` | no |
| <a name="input_create"></a> [create](#input\_create) | (Optional) Determines whether resources will be created (affects all resources). Default is TRUE. | `bool` | `true` | no |
| <a name="input_create_igw"></a> [create\_igw](#input\_create\_igw) | (Optional) Determines whether the internet gateway will be created. Default is FALSE. | `bool` | `false` | no |
| <a name="input_description"></a> [description](#input\_description) | (Optional) The description of VPC Network. | `string` | `null` | no |
| <a name="input_is_default"></a> [is\_default](#input\_is\_default) | (Optional) Determines the VPC Network is default network. Deafult is FALSE. | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_vpc_cidr"></a> [vpc\_cidr](#output\_vpc\_cidr) | The CIDR of VPC Network. |
| <a name="output_vpc_id"></a> [vpc\_id](#output\_vpc\_id) | The ID of VPC Network. |
| <a name="output_vpc_name"></a> [vpc\_name](#output\_vpc\_name) | The name of VPC Network. |
<!-- END_TF_DOCS -->

## Development

1. Install `terrform`, `tflint`, `terraform-docs` and `make`
2. Using make

```
make help
```

## Contributing

All code contributions must go through a pull request and approved by a core developer before being merged. 
This is to ensure proper review of all the code.

Fork the project, create a feature branch, and send a pull request.

If you would like to help take a look at the [list of issues](https://github.com/tofu-modules/terraform-bizflycloud-vpc/issues).

## License

This project is released under the MIT License.   
Copyright © 2026 [Oanh Nguyen](https://github.com/oanhnn)   
Please see [License File](https://github.com/tofu-modules/terraform-bizflycloud-vpc/blob/main/LICENSE) for more information.
