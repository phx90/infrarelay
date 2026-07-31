# Terraform AWS blueprint

The default plan creates **nothing**. AWS creation requires both `enable_cloud_resources=true` and `confirmation="CREATE-INFRARELAY"`. EKS worker nodes, EKS control plane, RDS, public IPv4/NAT alternatives, traffic and storage incur charges. Run `terraform init -backend=false`, `terraform fmt -check -recursive`, `terraform validate`, then `terraform plan` from `environments/development`.

For teams, copy `backend.tf.example`, create a versioned encrypted S3 bucket plus DynamoDB locking table separately, and restrict state access with IAM. Before destruction: back up RDS, disable its deletion protection deliberately, review `terraform plan -destroy`, then run `terraform destroy` only in the intended workspace/account. This design omits NAT gateways to limit cost; private nodes need VPC endpoints or a reviewed egress design before apply.
