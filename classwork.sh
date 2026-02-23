#!/bin/bash

# Overwrite the report file at the start of each run
echo "----------------------------------------" > /home/ubuntu/classhere/aws_report.txt
echo "AWS Report - $(date)" >> /home/ubuntu/classhere/aws_report.txt

# IAM Users
echo "IAM Users:" >> /home/ubuntu/classhere/aws_report.txt
aws iam list-users --query 'Users[].UserName' --output text >> /home/ubuntu/classhere/aws_report.txt

# EC2 Instances
echo "EC2 Instances:" >> /home/ubuntu/classhere/aws_report.txt
aws ec2 describe-instances --query 'Reservations[].Instances[].{ID:InstanceId, State:State.Name, Type:InstanceType, PublicIP:PublicIpAddress}' --output table >> /home/ubuntu/classhere/aws_report.txt

# S3 Buckets
echo "S3 Buckets:" >> /home/ubuntu/classhere/aws_report.txt
aws s3api list-buckets --query 'Buckets[].{Name:Name, Created:CreationDate}' --output table >> /home/ubuntu/classhere/aws_report.txt

# Lambda Functions
echo "Lambda Functions:" >> /home/ubuntu/classhere/aws_report.txt
aws lambda list-functions --query 'Functions[].{Name:FunctionName, Runtime:Runtime, LastModified:LastModified}' --output table >> /home/ubuntu/classhere/aws_report.txt

echo "Report generated successfully at /home/ubuntu/classhere/aws_report.txt"




