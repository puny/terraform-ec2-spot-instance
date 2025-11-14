
# 보안그룹
data "aws_security_group" "judy_base_sg" {
  id = "sg-0c61b37d770502b62" 
  vpc_id = data.aws_vpc.judy-vpc.id
}

