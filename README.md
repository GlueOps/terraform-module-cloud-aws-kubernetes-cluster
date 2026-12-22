<!-- BEGIN_TF_DOCS -->
# terraform-module-cloud-aws-kubernetes-cluster

This terraform module is to help you quickly deploy a EKS cluster on Amazon Web Services (AWS). This is part of the opionated GlueOps Platform. If you came here directly then you should probably visit https://github.com/glueops/admiral as that is the start point.

## Prerequisites to use this Terraform module

- A Dedicated AWS Sub account
- An IAM role in that account that requires an external ID, created with [`setup-role.sh`](https://github.com/GlueOps/aws-customer-access)
- AWS credentials that can assume that role
- Service Quotas (Depending on Cluster Size)

### Example usage of module

```hcl
module "captain" {
  iam_role_to_assume   = "arn:aws:iam::111122223333:role/glueops-captain-role"
  iam_role_external_id = "<external ID for this account>"
  source               = "git::https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster.git?ref=<version>"
  eks_version          = "1.35"
  # kubernetesVersion and addonName provided
  # renovate: eksAddonsFilter={"kubernetesVersion":"1.35","addonName":"aws-ebs-csi-driver"}
  csi_driver_version = "v1.67.2-eksbuild.1"

  # kubernetesVersion and addonName provided
  # renovate: eksAddonsFilter={"kubernetesVersion":"1.35","addonName":"coredns"}
  coredns_version    = "v1.14.7-eksbuild.48"

  # kubernetesVersion and addonName provided
  # renovate: eksAddonsFilter={"kubernetesVersion":"1.35","addonName":"kube-proxy"}
  kube_proxy_version = "v1.35.3-eksbuild.62"
  vpc_cidr_block     = "10.65.0.0/26"
  region             = "us-west-2"
  availability_zones = ["us-west-2a", "us-west-2b"]
  private_subnets_enabled = false
  node_pools = [
#    {
#      "kubernetes_version" : "1.35",
#      "ami_release_version" : "1.35.9-20261031",
#      "ami_type" : "AL2023_x86_64_STANDARD",
#      "instance_type" : "t3a.large",
#      "name" : "glueops-platform-node-pool-1",
#      "node_count" : 4,
#      "spot" : false,
#      "disk_size_gb" : 20,
#      "max_pods" : 110,
#      "enable_ssm" : true,
#      "enable_cve_2026_31431_mitigation" : true,
#      "enable_gp3_volumes" : true,
#      "ssh_key_pair_names" : [],
#      "kubernetes_labels" : {
#        "glueops.dev/role" : "glueops-platform"
#      },
#      "kubernetes_taints" : [
#        {
#          key    = "glueops.dev/role"
#          value  = "glueops-platform"
#          effect = "NO_SCHEDULE"
#        }
#      ]
#    },
#    {
#      "kubernetes_version" : "1.35",
#      "ami_release_version" : "1.35.9-20261031",
#      "ami_type" : "AL2023_x86_64_STANDARD",
#      "instance_type" : "t3a.medium",
#      "name" : "glueops-platform-node-pool-argocd-app-controller-1",
#      "node_count" : 2,
#      "spot" : false,
#      "disk_size_gb" : 20,
#      "max_pods" : 110,
#      "enable_ssm" : true,
#      "enable_cve_2026_31431_mitigation" : true,
#      "enable_gp3_volumes" : true,
#      "ssh_key_pair_names" : [],
#      "kubernetes_labels" : {
#        "glueops.dev/role" : "glueops-platform-argocd-app-controller"
#      },
#      "kubernetes_taints" : [
#        {
#          key    = "glueops.dev/role"
#          value  = "glueops-platform-argocd-app-controller"
#          effect = "NO_SCHEDULE"
#        }
#      ]
#    },
#    {
#      "kubernetes_version" : "1.35",
#      "ami_release_version" : "1.35.9-20261031",
#      "ami_type" : "AL2023_x86_64_STANDARD",
#      "instance_type" : "t3a.medium",
#      "name" : "clusterwide-node-pool-1",
#      "node_count" : 2,
#      "spot" : false,
#      "disk_size_gb" : 20,
#      "max_pods" : 110,
#      "enable_ssm" : true,
#      "enable_cve_2026_31431_mitigation" : true,
#      "enable_gp3_volumes" : true,
#      "ssh_key_pair_names" : [],
#      "kubernetes_labels" : {},
#      "kubernetes_taints" : []
#    }
  ]
  peering_configs = [
#    {
#    vpc_peering_connection_id = "pcx-0df92b5241651ba92"
#    destination_cidr_block = "10.69.0.0/26"
#    }
  ]
}
```

## Upgrade from v0.56.0 or older

`iam_role_external_id` is now required. The upgrade itself does not change any AWS resources.

### 1. Upgrade the module

You can do this for every cluster at once. The old access key keeps working, because a role that doesn't require an external ID ignores it.

1. Generate an external ID with `uuidgen`, a different one for each AWS account, and save it in the customer's record. If `setup-role.sh` has already been run in the account, use the ID it printed instead.
2. In the cluster's `module` block, update `ref` and add the ID:

   ```hcl
   iam_role_external_id = "<external ID for this account>"
   ```

   Take the role ARN and the external ID from the same customer's record, and check the account ID in the ARN. Copying both from another customer would point this cluster at that customer's account.
3. Run `tofu init` and `tofu plan`. If the upgrade changes any resources, stop and find out why before applying.

To roll back, restore the old `ref` **and** remove `iam_role_external_id`, which older versions reject.

### 2. Switch from the access key to the hub

Do this one account at a time, after part 1. **When the customer runs `setup-role.sh`, OpenTofu and kubectl stop working with the old key**, so have your hub login ready and agree on a time. If the hub can't get in, the customer can run the undo command that the script printed, which brings the old key back.

1. Send the customer the [`setup-role.sh` command](https://github.com/GlueOps/aws-customer-access#run-it) with `--tenant-account-id <their account ID>` and `--external-id <ID from part 1>` added. Without `--external-id`, the script generates a different ID and the hub can't get in.

   If `iam_role_to_assume` is not `glueops-captain-role`, also add `--role-name <that role's name>`. Don't switch an existing cluster to another role, or you can lose Kubernetes admin.
2. Remove the old keys from your shell and any `.env` file, because they silently override `AWS_PROFILE`. **Keep a copy somewhere safe until step 6 is done**: AWS never shows a secret key again.

   ```bash
   unset AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN
   export AWS_PROFILE=glueops-access
   aws sso login
   aws sts get-caller-identity   # must show the hub account, not the customer's
   ```

3. Set up the customer's profile (`acmecorp` below) and [test access from the hub](https://github.com/GlueOps/aws-customer-access#onboard-an-account). It must work with the external ID and fail without it.
4. Run `tofu plan` with the **hub** profile. The module assumes the customer's role itself, so the customer's profile does not work here.
5. Point kubectl at the **customer's** profile, because `--role-arn` cannot send an external ID:

   ```bash
   aws eks update-kubeconfig --region <cluster region> --name captain-cluster --profile acmecorp
   kubectl get nodes
   ```

6. Apply a change through the hub before anyone deletes the old key. Versions v0.56.0 and older cannot use the hub, so rolling back to them needs that key and the script's undo command.
7. Tell the customer that the new access works, and send them the steps to [remove the old user and key](https://github.com/GlueOps/aws-customer-access#remove-the-old-user-and-key).

| Error | Fix |
|---|---|
| `The argument "iam_role_external_id" is required` | Add the external ID, as in part 1. |
| `Cannot assume IAM Role` or `AccessDenied` from tofu | Check that `aws sts get-caller-identity` shows the hub account, and that the external ID matches the role's trust policy. |
| `AccessDenied` from kubectl | The kubeconfig still uses `--role-arn`. Point it at the customer's profile. |

## VPC Peering

This terraform module expects only to be an accepter VPC. This means a VPC peering request must come from the requesting account. As an accepter VPC you must provide the requester your VPC ID, your AWS Account ID (The subaccount being used for the cluster deployment), and the VPC CIDR you configured for the cluster deployment.

When providing them with the above, please ask them to [enable DNS resolution of hosts within the requester VPC](https://docs.aws.amazon.com/vpc/latest/peering/modify-peering-connections.html#vpc-peering-dns).

### EFS/NFS Example Manifest

```yaml
apiVersion: v1
kind: PersistentVolume
metadata:
  name: nfs-pv-test
spec:
  storageClassName: efs-fun-test
  capacity:
    storage: 1000Gi # Adjust based on your needs
  accessModes:
    - ReadWriteMany
  persistentVolumeReclaimPolicy: Retain
  mountOptions:
      - timeo=600
      - retrans=2
      - nfsvers=4.1
      - rsize=1048576
      - wsize=1048576
      - noresvport
      - hard
  nfs:
    path: /
    server: nfs.nonprod.antoniostacos.onglueops.com
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: my-pvc
spec:
  accessModes:
    - ReadWriteMany
  storageClassName: efs-fun-test
  resources:
    requests:
      storage: 1Gi
---
apiVersion: v1
kind: Pod
metadata:
  name: my-pod
spec:
  containers:
    - name: my-container
      image: nginx
      volumeMounts:
        - name: my-volume
          mountPath: /mnt/data  # Mount path within the container
          subPath: pod1-fun
  volumes:
    - name: my-volume
      persistentVolumeClaim:
        claimName: my-pvc  # Name of the PVC to be mounted
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | 6.53.0 |
| <a name="requirement_kubernetes"></a> [kubernetes](#requirement\_kubernetes) | 2.24.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | 3.6.3 |
| <a name="requirement_tls"></a> [tls](#requirement\_tls) | 4.0.6 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.53.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_kubernetes"></a> [kubernetes](#module\_kubernetes) | cloudposse/eks-cluster/aws | 3.0.0 |
| <a name="module_node_pool"></a> [node\_pool](#module\_node\_pool) | cloudposse/eks-node-group/aws | 3.4.0 |
| <a name="module_subnets"></a> [subnets](#module\_subnets) | cloudposse/dynamic-subnets/aws | 3.1.1 |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | cloudposse/vpc/aws | 3.0.0 |
| <a name="module_vpc_peering_accepter_with_routes"></a> [vpc\_peering\_accepter\_with\_routes](#module\_vpc\_peering\_accepter\_with\_routes) | ./modules/vpc_peering_accepter_with_routes | n/a |

## Resources

| Name | Type |
|------|------|
| [aws_eks_addon.coredns](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/eks_addon) | resource |
| [aws_eks_addon.ebs_csi](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/eks_addon) | resource |
| [aws_eks_addon.kube_proxy](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/eks_addon) | resource |
| [aws_iam_role.eks_addon_ebs_csi_role](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.ebs_csi](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/iam_role_policy_attachment) | resource |
| [aws_security_group.captain](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/security_group) | resource |
| [aws_security_group_rule.allow_all_within_group](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.captain_egress_all_ipv4](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/resources/security_group_rule) | resource |
| [aws_iam_openid_connect_provider.provider](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/data-sources/iam_openid_connect_provider) | data source |
| [aws_iam_policy_document.eks_assume_addon_role](https://registry.terraform.io/providers/hashicorp/aws/6.53.0/docs/data-sources/iam_policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_availability_zones"></a> [availability\_zones](#input\_availability\_zones) | The availability zones to deploy into | `list(string)` | <pre>[<br/>  "us-west-2a",<br/>  "us-west-2b",<br/>  "us-west-2c"<br/>]</pre> | no |
| <a name="input_coredns_version"></a> [coredns\_version](#input\_coredns\_version) | You should grab the appropriate version number from: https://docs.aws.amazon.com/eks/latest/userguide/managing-coredns.html | `string` | `"v1.14.7-eksbuild.22"` | no |
| <a name="input_csi_driver_version"></a> [csi\_driver\_version](#input\_csi\_driver\_version) | You should grab the appropriate version number from: https://github.com/kubernetes-sigs/aws-ebs-csi-driver/blob/master/CHANGELOG.md | `string` | `"v1.67.2-eksbuild.1"` | no |
| <a name="input_eks_version"></a> [eks\_version](#input\_eks\_version) | The version of EKS to deploy | `string` | `"1.35"` | no |
| <a name="input_iam_role_external_id"></a> [iam\_role\_external\_id](#input\_iam\_role\_external\_id) | The external ID (a UUID) that the role in iam\_role\_to\_assume requires, set with setup-role.sh from https://github.com/GlueOps/aws-customer-access. It is not a secret. Use a literal value, not a resource output. | `string` | n/a | yes |
| <a name="input_iam_role_to_assume"></a> [iam\_role\_to\_assume](#input\_iam\_role\_to\_assume) | The full ARN of the IAM role to assume | `string` | n/a | yes |
| <a name="input_kube_proxy_version"></a> [kube\_proxy\_version](#input\_kube\_proxy\_version) | You should grab the appropriate version number from: https://docs.aws.amazon.com/eks/latest/userguide/managing-kube-proxy.html | `string` | `"v1.35.3-eksbuild.62"` | no |
| <a name="input_node_pools"></a> [node\_pools](#input\_node\_pools) | node pool configurations:<br/>  - name (string): Name of the node pool. MUST BE UNIQUE! Recommended to use YYYYMMDD in the name<br/>  - node\_count (number): number of nodes to create in the node pool.<br/>  - instance\_type (string): Instance type to use for the nodes. ref: https://instances.vantage.sh/<br/>  - kubernetes\_version (string): Generally this is the same version as the EKS cluster. But if doing a node pool upgrade this may be a different version.<br/>  - ami\_release\_version (string): AMI Release version to use for EKS worker nodes. ref: https://github.com/awslabs/amazon-eks-ami/releases<br/>  - ami\_type (string): e.g. AMD64 or ARM<br/>  - spot (bool): Enable spot instances for the nodes. DO NOT ENABLE IN PROD!<br/>  - disk\_size\_gb (number): Disk size in GB for the nodes.<br/>  - max\_pods (number): max pods that can be scheduled per node.<br/>  - enable\_ssm (bool): enable AWS SSM access<br/>  - enable\_cve\_2026\_31431\_mitigation (bool): enable mitigation for CVE-2026-31431 (Copy Fail) Toolkit<br/>  - enable\_gp3\_volumes (bool): enable gp3 storage otherwise use gp2 storage<br/>  - ssh\_key\_pair\_names (list(string)): List of SSH key pair names to associate with the nodes. ref: https://us-west-2.console.aws.amazon.com/ec2/home?region=us-west-2#KeyPairs:<br/>  - kubernetes\_labels (map(string)): Map of labels to apply to the nodes. ref: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/<br/>  - kubernetes\_taints (list(object)): List of taints to apply to the nodes. ref: https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/ | <pre>list(object({<br/>    name                             = string<br/>    node_count                       = number<br/>    instance_type                    = string<br/>    kubernetes_version               = string<br/>    ami_release_version              = string<br/>    ami_type                         = string<br/>    spot                             = bool<br/>    disk_size_gb                     = number<br/>    max_pods                         = number<br/>    enable_ssm                       = bool<br/>    enable_cve_2026_31431_mitigation = bool<br/>    enable_gp3_volumes               = bool<br/>    ssh_key_pair_names               = list(string)<br/>    kubernetes_labels                = map(string)<br/>    kubernetes_taints = list(object({<br/>      key    = string<br/>      value  = string<br/>      effect = string<br/>    }))<br/><br/>  }))</pre> | <pre>[<br/>  {<br/>    "ami_release_version": "1.35.9-20261031",<br/>    "ami_type": "AL2023_x86_64_STANDARD",<br/>    "disk_size_gb": 20,<br/>    "enable_cve_2026_31431_mitigation": false,<br/>    "enable_gp3_volumes": false,<br/>    "enable_ssm": false,<br/>    "instance_type": "t3a.large",<br/>    "kubernetes_labels": {},<br/>    "kubernetes_taints": [],<br/>    "kubernetes_version": "1.35",<br/>    "max_pods": 110,<br/>    "name": "default-pool",<br/>    "node_count": 1,<br/>    "spot": false,<br/>    "ssh_key_pair_names": []<br/>  }<br/>]</pre> | no |
| <a name="input_peering_configs"></a> [peering\_configs](#input\_peering\_configs) | A list of maps containing VPC peering configuration details | <pre>list(object({<br/>    vpc_peering_connection_id = string<br/>    destination_cidr_block    = string<br/>  }))</pre> | `[]` | no |
| <a name="input_private_subnets_enabled"></a> [private\_subnets\_enabled](#input\_private\_subnets\_enabled) | enable private subnets | `bool` | `false` | no |
| <a name="input_region"></a> [region](#input\_region) | The AWS region to deploy into | `string` | n/a | yes |
| <a name="input_vpc_cidr_block"></a> [vpc\_cidr\_block](#input\_vpc\_cidr\_block) | The CIDR block for the VPC | `string` | `"10.65.0.0/26"` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
