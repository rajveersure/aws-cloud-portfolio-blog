\# AWS Cloud Portfolio Blog (Terraform)



This project demonstrates building and deploying a cloud-based static portfolio/blog on AWS using Terraform (Infrastructure as Code).



---



\## Project Objectives



\- Deploy a static website on AWS

\- Use Terraform for infrastructure provisioning

\- Build AWS networking using VPC and subnets

\- Showcase real-world cloud architecture



---



\## AWS Services Used



\- Amazon S3 – Static website hosting

\- Amazon CloudFront – Global CDN

\- Amazon VPC – Custom networking

\- Public \& Private Subnets

\- Internet Gateway \& Route Tables

\- Application Load Balancer

\- Terraform (IaC)

\- GitHub



---



\## Architecture Summary



\- Custom VPC with public \& private subnets

\- S3 bucket hosting static files

\- CloudFront serving content globally

\- ALB prepared for backend expansion

\- Infrastructure fully managed by Terraform



---



\## Project Structure



aws-cloud-portfolio-blog/

\- main.tf

\- provider.tf

\- variables.tf

\- outputs.tf

\- vpc.tf

\- routes.tf

\- alb.tf

\- s3-policy.tf

\- public-access.tf

\- README.md



---



\## Terraform Commands Used



terraform init  

terraform validate  

terraform plan  

terraform apply  

terraform output  



---



\## Outputs



\- S3 Bucket Name

\- CloudFront Distribution ID



---



\## Future Enhancements



\- HTTPS using ACM

\- Route 53 custom domain

\- CI/CD with GitHub Actions

\- EC2 Auto Scaling



---



\## Author



Rajveer Sure  

AWS Cloud \& Terraform Project



