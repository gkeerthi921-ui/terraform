resource "aws_security_group" "main" {
  name        = var.sg_name
  description = "secutity group cretion by custom model"
  vpc_id      = var.vpc_id
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = merge (
    var.sg_tags,
    local.common_tags,{
        name = "${local.common_name}-${var.sg_name}"
    }
    )
     }

