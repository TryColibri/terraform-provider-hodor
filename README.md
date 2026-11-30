# Terraform provider for Hodor

The `hodor` provider manages a [Hodor](https://hodor.ai) workspace with Terraform: its
connectors, groups, contracts and contract versions, through the Hodor public API.

## Documentation

The provider's documentation is on the Terraform Registry:
[registry.terraform.io/providers/trycolibri/hodor](https://registry.terraform.io/providers/trycolibri/hodor/latest/docs).
It says how to configure the provider, documents every resource and data source with
examples, and holds the guides.

## Requirements

Terraform 1.11 or later. A connector's API key is a
[write-only argument](https://developer.hashicorp.com/terraform/language/resources/ephemeral#write-only-arguments),
which older versions do not support.

## Reporting an issue

Open an issue on
[TryColibri/terraform-provider-hodor](https://github.com/TryColibri/terraform-provider-hodor/issues)
with the provider version, the Terraform version, the configuration that fails and the
error. Never paste an API key in an issue.

## Contributing

Pull requests are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) explains how to build the
provider, generate its documentation and run its tests.

## License

See [LICENSE](LICENSE).
