# CloudWatch Log Group for ECS
resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.environment}-${var.project_name}"
  retention_in_days = var.log_retention_days

  tags = {
    Name = "${var.environment}-${var.project_name}-ecs-logs"
  }
}
