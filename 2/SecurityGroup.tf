// Arquivo para criar um security group que permite tráfego TLS (porta 443) de entrada e todo o tráfego de saída


resource "aws_security_group" "allow_tls" {  
    
    name = "My-SG"
    description = "My-SG"
    vpc_id = aws_vpc.main.id // referencia o ID do VPC criado no arquivo VPC.tf 

    tags = { 
        Name = "My-SG" // Tag para organização 
    }
}

// === PERMITE TRÁFEGO VIA SSH PELO MEU IP ===
resource "aws_vpc_security_group_ingress_rule" "sshFromMyIp" { 

    security_group_id = aws_security_group.My-SG.id // referencia o ID do security group criado acima
    cidr_ipv4 = ["186.195.35.166/32"]  
    from_port = 22 
    ip_protocol = "tcp" 
    to_port = 22 
}

// === PERMITE TRÁFEGO VIA HTTP ===
resource "aws_vpc_security_group_ingress_rule" "allow_http" { 

    security_group_id = aws_security_group.My-SG.id // referencia o ID do security group criado acima
    cidr_ipv4 = ["0.0.0.0/0"] 
    from_port = 80
    ip_protocol = "tcp" // Protocolo de entrada do tráfego TLS
    to_port = 80
}

// === PERMITE TODO O TRÁFEGO DE SAÍDA PARA IPV4 ===
resource "aws_vpc_security_group_egress_rule" "allow_all_Outbound_ipv4" { 
    
    security_group_id = aws_security_group.My-SG.id // referencia o ID do security group criado acima
    cidr_ipv4 = "0.0.0.0/0" // permite todo o tráfego de saída para qualquer endereço IPv4
    ip_protocol = "-1" // permite todo o tráfego de saída para qualquer protocolo
}

// === PERMITE TODO O TRÁFEGO DE SAÍDA PARA IPV6 ===
resource "aws_vpc_security_group_egress_rule" "allow_all_Outbound_ipv6" { 

    security_group_id = aws_security_group.My-SG.id // referencia o ID do security group criado acima
    cidr_ipv6 = "::/0" // permite todo o tráfego de saída para qualquer endereço IPv6
    ip_protocol = "-1" // permite todo o tráfego de saída para qualquer protocolo
}