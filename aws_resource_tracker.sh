#!/bin/bash


########################################
# Author : RealSteel
# Date : 22/11/25
# Version: V1
#
# This script will report the AWS resource usage

################################################

# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM Users


set -x 

# list s3 bucket
echo "List of S3"
aws s3 ls  >> resources_tracker.txt
# list EC2 Instance
echo "List of EC2"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >> resources_tracker.txt


# list lambda
echo "List of lambda"
aws lambda list-functions >> resources_tracker.txt


# list IAM users
echo "List of IAM users"
aws  iam list-users >> resources_tracker.txt


