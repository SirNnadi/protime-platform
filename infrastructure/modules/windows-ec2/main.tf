
data "aws_ssm_parameter" "windows_ami" {
  name = "/aws/service/ami-windows-latest/Windows_Server-2022-English-Full-Base"
}

resource "aws_security_group" "windows" {
  name        = "${var.project_name}-${var.environment}-windows-sg"
  description = "Windows server managed through Systems Manager"
  vpc_id      = var.vpc_id

  egress {
    description = "Outbound HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-windows-sg"
  }
}

resource "aws_instance" "windows" {
  ami           = data.aws_ssm_parameter.windows_ami.value
  instance_type = var.instance_type

  subnet_id                   = var.subnet_id
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.windows.id
  ]

  iam_instance_profile = var.instance_profile_name

  monitoring = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = var.root_volume_size
    encrypted             = true
    delete_on_termination = true
  }

  credit_specification {
    cpu_credits = "standard"
  }

  lifecycle {
    ignore_changes = [ami]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-windows"
    OS   = "Windows"
    Role = "ApplicationServer"
  }
}
