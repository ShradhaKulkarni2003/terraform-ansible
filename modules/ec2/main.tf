resource "aws_instance" "ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id 
  vpc_security_group_ids = var.security_group_ids
  key_name               = var.key_name

  associate_public_ip_address = var.associate_public_ip

   #ROOT DISK CONFIGURATION
  root_block_device {
    volume_size = var.root_volume_size   # size in GB
    volume_type = "gp3"
    delete_on_termination = true
  }
  
  tags = {
    Name = var.name
  }


}

# disk_space
# sshkey add
# storage type 
