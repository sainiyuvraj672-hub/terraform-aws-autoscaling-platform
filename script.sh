#!/bin/bash

exec > /var/log/user-data.log 2>&1

sleep 20

amazon-linux-extras install nginx1 -y

systemctl enable nginx
systemctl start nginx

TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
-H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -s \
-H "X-aws-ec2-metadata-token:$TOKEN" \
http://169.254.169.254/latest/meta-data/instance-id)

PRIVATE_IP=$(curl -s \
-H "X-aws-ec2-metadata-token:$TOKEN" \
http://169.254.169.254/latest/meta-data/local-ipv4)

PUBLIC_IP=$(curl -s \
-H "X-aws-ec2-metadata-token:$TOKEN" \
http://169.254.169.254/latest/meta-data/public-ipv4)

HOSTNAME=$(hostname)

cat > /usr/share/nginx/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Yuvraj ALB + ASG</title>

<style>
body{
background:#0f172a;
color:white;
font-family:Arial;
padding:50px;
}
.card{
max-width:700px;
padding:30px;
background:#1e293b;
border-radius:20px;
}
h1{
color:#38bdf8;
}
</style>

</head>

<body>

<div class="card">

<h1>🚀 Yuvraj ALB + ASG + Terraform ☁️</h1>

<p>⚖️ Auto Scaling is alive</p>

<p>🖥️ Hostname: $HOSTNAME</p>

<p>🆔 Instance ID: $INSTANCE_ID</p>

<p>🌍 Public IP: $PUBLIC_IP</p>

<p>🏠 Private IP: $PRIVATE_IP</p>

<p>🔥 Served by ALB</p>

<p>🟢 Healthy Target</p>

</div>

</body>
</html>
EOF

systemctl restart nginx