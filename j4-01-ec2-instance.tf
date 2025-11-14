
module "ec2_public" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  #version = "5.0.0"  
  version = "6.1.4"   

  name = "${local.name}-new-ec2"
  ami = data.aws_ami.al2023.id
  create_spot_instance = true
  spot_price = "0.006"
  spot_type = "persistent"
  # spot 인스턴스가 생성 이행될때까지 기다렸다림 (나중에 생성된 인스턴스에 태그 붙이기위해)
  spot_wait_for_fulfillment = true
  instance_type = var.instance_type
  key_name = var.instance_keypair  

  subnet_id = data.aws_subnet.judy-sg-public-2c.id
  vpc_security_group_ids = [data.aws_security_group.judy_base_sg.id]
  tags = merge( local.common_tags,
    {
      Name = "workshop-stop-instance"
    }
  )

}

