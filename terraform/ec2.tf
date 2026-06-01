resource "aws_instance" "bastion_instance" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.small"
  vpc_security_group_ids = [aws_security_group.public_sg.id]
  associate_public_ip_address = true
  key_name = aws_key_pair.k8s_key.key_name
  subnet_id = aws_subnet.public_subnet1.id
  tags = {
    Name = "bastion"
  }
}

resource "aws_instance" "cluster_instance" {
  count         = 3
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.small"
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  associate_public_ip_address = false
  key_name = aws_key_pair.k8s_key.key_name
  subnet_id = aws_subnet.private_subnet1.id
  tags = {
    Name = var.cluster[count.index]
  }
}

resource "aws_key_pair" "k8s_key" {
  key_name   = "k8s-key"
  public_key = file("~/.ssh/id_rsa.pub")
}