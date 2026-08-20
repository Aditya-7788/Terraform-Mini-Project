resource "aws_instance" "my_ec2_instance" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name      = aws_key_pair.generated_key.key_name
  subnet_id     = aws_subnet.pro-public-subnet.id
  vpc_security_group_ids = [aws_security_group.pro-sg.id]
  associate_public_ip_address = true

 user_data = <<-EOF
            #!/bin/bash
            sudo apt update -y
            sudo apt install docker.io -y
            sudo systemctl start docker
            sudo systemctl enable docker
            sudo usermod -aG docker ubuntu
            sudo docker pull aditya7788/testapp:03
            sudo docker run -d -p 80:80 --name testapp-container aditya7788/testapp:03
            EOF
              
  tags = {
    Name = "my-ec2-instance"
  }
  
}

