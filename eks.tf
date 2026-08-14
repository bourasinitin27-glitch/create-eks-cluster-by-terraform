module "eks" {
  source  = "terraform-aws-modules/eks/aws"

   name = "my-eks-cluster"
   kubernets_version = "6.52.0"

   vpc_id = module.vpc.vpc_id
   subnet_ids = module.vpc.private_subnets
   control_plane_subnet_ids = module.vpc.intra_subnets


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
