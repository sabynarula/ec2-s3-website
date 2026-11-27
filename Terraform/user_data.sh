
#!/bin/bash
set -euxo pipefail

# Update packages and install Nginx
dnf update -y
dnf install -y nginx
dnf install -y awscli

# Create website
cat > /usr/share/nginx/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>AWS DevOps Portfolio Project</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f6fa;
            text-align: center;
            padding: 80px 20px;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            max-width: 650px;
            margin: auto;
        }
        h1 { color: #232f3e; }
        p { color: #444; }
    </style>
</head>
<body>
    <div class="container">
        <h1>AWS EC2 Deployment Successful!</h1>
        <p>Website hosted on Amazon Linux and Nginx.</p>
        <p>Infrastructure provisioned using Terraform.</p>
        <p>Automated deployment using EC2 User Data.</p>
    </div>
</body>
</html>
HTML

# Start and enable Nginx
systemctl enable nginx
systemctl start nginx

# Create deployment status file
echo "Deployment successful on $(date -u)" \
    > /tmp/deployment-status.txt

# Upload status file to S3 using EC2 IAM role
for attempt in {1..5}; do
    if aws s3 cp /tmp/deployment-status.txt \
        "s3://${bucket_name}/deployment-status.txt" \
        --region "${aws_region}"; then
        break
    fi

    echo "S3 upload attempt $${attempt} failed"
    sleep 10
done
