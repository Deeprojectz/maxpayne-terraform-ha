resource "aws_launch_template" "maxpayne_lt" {
  name_prefix   = "maxpayne-lt-"
  image_id      = var.ami
  instance_type = var.instance_type

  # Automatically set new template versions as the default
  update_default_version = true

  vpc_security_group_ids = [aws_security_group.maxpayne_ha_sg.id] # Replace with your Security Group ID

  # Enforce IMDSv2 for security
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  # Optional: Boot script (must be base64 encoded)
  user_data = filebase64("user_data.sh")

  # Tags applied directly to the EC2 instances and EBS volumes
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name        = "maxpayne-app"
      Environment = "dev"
    }
  }
}

resource "aws_autoscaling_group" "maxpayne_asg" {
  name_prefix         = "maxpayne-asg-"
  desired_capacity    = 3
  max_size            = 6
  min_size            = 3
  vpc_zone_identifier = var.subnet_ids

  health_check_type         = "EC2"
  health_check_grace_period = 300

  launch_template {
    id      = aws_launch_template.maxpayne_lt.id
    version = aws_launch_template.maxpayne_lt.latest_version
  }
  tag {
    key                 = "Environment"
    value               = "dev"
    propagate_at_launch = false
  }
}

