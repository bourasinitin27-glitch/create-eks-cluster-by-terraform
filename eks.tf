module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

 cluster_name   = local.name
 cluster_endpoint_public_access = true

 vpc_id = module.vpc.vpc_id
 subnet_ids = module.vpc.private_subnets
 control_plane_subnet_ids = module.vpc.intra_subnets

 

   cluster_addons = {
     vpc-cni = {
       most-recent = true
     }
     kube-proxy = {
       most-recent = true 
     }
     core-dns = {
       most-recent = true
     }
   }


 eks_managed_node_defaults = {  
  instance_type = ["t2.medium"]
  attach_cluster_primary_security_group = true
 }

  eks_managed_node_groups = {
    nit_cluster_ng = {
      instance_types = ["t2.medium"]

      min_size     = 2
      max_size     = 3
      desired_size = 2
    }
  }
 tags = {
   Env = local.env
   Terraform = true
 }
 }
