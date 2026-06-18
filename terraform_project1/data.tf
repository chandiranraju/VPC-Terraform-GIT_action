data "http" "my_ip" { #this data source fetches the public IP address of the machine running Terraform by making an HTTP request to a service that returns the caller's IP address. The result can be used in your Terraform configuration, for example, to restrict access to resources based on the caller's IP.
  url = "https://checkip.amazonaws.com"
}

