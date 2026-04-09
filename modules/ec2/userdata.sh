#!/bin/bash
set -e

# Update system
apt-get update -y

# Install CloudWatch Agent
wget https://s3.amazonaws.com/amazoncloudwatch-agent/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb
dpkg -i amazon-cloudwatch-agent.deb

# Wait for IAM + SSM to be ready (IMPORTANT)
sleep 30

# Fetch config from SSM (RETRY LOOP 🔥)
for i in {1..5}
do
  /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
    -a fetch-config \
    -m ec2 \
    -c ssm:${ssm_parameter_name} \
    -s && break

  echo "Retrying CloudWatch Agent config..."
  sleep 10
done

# Enable service
systemctl enable amazon-cloudwatch-agent
systemctl restart amazon-cloudwatch-agent 