# Professional Cloud Web App

## 🚀 Project Overview

A production-ready cloud web application built on AWS using Terraform, featuring auto-scaling, load balancing, CDN, and a managed database.

## 🏗️ Architecture

- **Frontend**: S3 + CloudFront (CDN)
- **Compute**: EC2 Auto Scaling Group (t3.micro)
- **Database**: RDS MySQL (db.t3.micro, Single-AZ)
- **Networking**: Custom VPC with public/private/database subnets
- **Load Balancing**: Application Load Balancer
- **CI/CD**: GitHub Actions

## 💰 Free Tier Optimizations

- ❌ No NAT Gateway (save ~$32/month)
- ❌ No Multi-AZ RDS
- ❌ No WAF
- ✅ ALB within free tier (750 hours/month)
- ✅ EC2 within free tier (750 hours/month)
- ✅ RDS within free tier (750 hours/month)
- ✅ CloudFront within free tier (1TB/month)

## 📁 Project Structure
