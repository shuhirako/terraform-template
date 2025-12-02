module "vpc" {
  source = "../../modules/vpc"

  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr          = var.vpc_cidr
  availability_zones = var.availability_zones
  ssh_allowed_cidrs  = var.ssh_allowed_cidrs
}

module "bastion" {
  source = "../../modules/bastion"

  project_name        = var.project_name
  environment         = var.environment
  vpc_id              = module.vpc.vpc_id
  public_subnet_ids   = module.vpc.public_subnet_ids
  ssh_prefix_list_id  = module.vpc.ssh_prefix_list_id
  instance_type       = var.bastion_instance_type
  key_pair_name       = var.key_pair_name
  enable_eip          = var.bastion_enable_eip
}

module "alb" {
  source = "../../modules/alb"

  project_name                      = var.project_name
  environment                       = var.environment
  vpc_id                           = module.vpc.vpc_id
  public_subnet_ids                = module.vpc.public_subnet_ids
  enable_deletion_protection        = var.enable_deletion_protection
  health_check_healthy_threshold    = var.health_check_healthy_threshold
  health_check_unhealthy_threshold  = var.health_check_unhealthy_threshold
  health_check_timeout              = var.health_check_timeout
  health_check_interval             = var.health_check_interval
  health_check_path                 = var.health_check_path
}

# Additional Target Group for ECS API
resource "aws_lb_target_group" "api" {
  name        = "${var.environment}-${var.project_name}-api-tg"
  port        = var.ecs_container_port
  protocol    = "HTTP"
  vpc_id      = module.vpc.vpc_id
  target_type = "ip"

  health_check {
    enabled             = true
    healthy_threshold   = var.api_health_check_healthy_threshold
    unhealthy_threshold = var.api_health_check_unhealthy_threshold
    timeout             = var.api_health_check_timeout
    interval            = var.api_health_check_interval
    path                = var.api_health_check_path
    matcher             = var.health_check_matcher
  }

  tags = {
    Name = "${var.environment}-${var.project_name}-api-tg"
  }
}

# Listener Rule for API path routing
resource "aws_lb_listener_rule" "api" {
  listener_arn = module.alb.listener_arn
  priority     = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.api.arn
  }

  condition {
    path_pattern {
      values = [var.api_path_pattern]
    }
  }

  tags = {
    Name = "${var.environment}-${var.project_name}-api-rule"
  }
}

module "ec2" {
  source = "../../modules/ec2"

  project_name               = var.project_name
  environment                = var.environment
  vpc_id                     = module.vpc.vpc_id
  vpc_cidr_block             = module.vpc.vpc_cidr_block
  private_subnet_ids         = module.vpc.protected_subnet_ids
  alb_security_group_id      = module.alb.alb_security_group_id
  target_group_arn           = module.alb.target_group_arn
  instance_count             = var.instance_count
  instance_type              = var.instance_type
  key_pair_name              = var.key_pair_name
  bastion_security_group_id  = module.bastion.security_group_id
}

module "rds" {
  source = "../../modules/rds"

  project_name           = var.project_name
  environment            = var.environment
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  ec2_security_group_id = module.ec2.security_group_id
  instance_class        = var.db_instance_class
  db_name              = var.db_name
  db_username          = var.db_username
  db_password          = var.db_password
  backup_retention_period = var.backup_retention_period
  skip_final_snapshot   = var.skip_final_snapshot
}

module "elasticache" {
  source = "../../modules/elasticache"

  project_name           = var.project_name
  environment            = var.environment
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  ec2_security_group_id = module.ec2.security_group_id
  node_type             = var.cache_node_type
  num_cache_nodes       = var.cache_num_nodes
}

module "ecs" {
  source = "../../modules/ecs"

  project_name           = var.project_name
  environment            = var.environment
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.protected_subnet_ids
  alb_security_group_id = module.alb.alb_security_group_id
  target_group_arn      = aws_lb_target_group.api.arn

  # Task Configuration
  task_cpu               = var.ecs_task_cpu
  task_memory            = var.ecs_task_memory
  container_name         = var.ecs_container_name
  container_image        = var.ecs_container_image
  container_port         = var.ecs_container_port
  environment_variables  = var.ecs_environment_variables
  health_check_command   = var.ecs_health_check_command

  # Service Configuration
  desired_count          = var.ecs_desired_count

  # CloudWatch Configuration
  log_retention_days     = var.ecs_log_retention_days
  enable_container_insights = var.ecs_enable_container_insights
}

module "route53" {
  source = "../../modules/route53"

  # Hosted Zones
  public_hosted_zone_id  = var.public_hosted_zone_id
  private_hosted_zone_id = var.private_hosted_zone_id

  # Public DNS Records
  alb_domain_name     = var.alb_domain_name
  alb_dns_name        = module.alb.alb_dns_name
  alb_zone_id         = module.alb.alb_zone_id
  bastion_domain_name = var.bastion_domain_name
  bastion_public_ip   = module.bastion.eip != null ? module.bastion.eip : module.bastion.public_ip

  # Private DNS Records
  rds_domain_name         = var.rds_domain_name
  rds_endpoint            = module.rds.rds_endpoint
  elasticache_domain_name = var.elasticache_domain_name
  elasticache_endpoint    = module.elasticache.elasticache_endpoint
}
