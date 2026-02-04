\# AWS Cloud Portfolio Blog (Terraform)



A static portfolio/blog website deployed on AWS using \*\*Terraform\*\*, \*\*S3\*\*, and \*\*CloudFront\*\*.  

This project demonstrates Infrastructure as Code (IaC), CDN-based content delivery, and secure, scalable cloud architecture.

https://d1cvadqd6j5ubq.cloudfront.net/

---



\## 🚀 Architecture Overview



\- \*\*Amazon S3\*\* – Hosts static website files (`index.html`, `error.html`)

\- \*\*Amazon CloudFront\*\* – Global CDN for low-latency content delivery

\- \*\*Terraform\*\* – Infrastructure provisioning and management

\- \*\*IAM \& S3 Policies\*\* – Secure access control



---



\## 🧱 AWS Services Used



\- Amazon S3 (Static Website Hosting)

\- Amazon CloudFront (CDN)

\- AWS IAM

\- Terraform (AWS Provider)



---



\## 📂 Project Structure

aws-cloud-portfolio-blog/

├── main.tf

├── provider.tf

├── variables.tf

├── outputs.tf

├── index.html

├── error.html

├── .gitignore

└── README.md






---

## ⚙️ How It Works

1. Terraform creates an S3 bucket for static hosting
2. Website files are uploaded using `aws_s3_object`
3. CloudFront is configured to serve content from S3
4. Public access is restricted to CloudFront only (best practice)
5. Outputs expose the bucket name and CDN endpoint

---

## 🛠️ Deployment Steps

```bash
terraform init
terraform plan
terraform apply


After deployment, access the website via the CloudFront distribution URL.

✅ Key Learnings

Infrastructure as Code using Terraform

Secure static website hosting on AWS

CDN configuration with CloudFront

Handling S3 public access restrictions correctly

Real-world cloud project structure

📌 Use Case

This project is suitable for:

Personal portfolio websites

Static blogs

Cloud engineering demonstrations

Resume and interview discussions

👤 Author

Raj
Aspiring Cloud Engineer | AWS | Terraform | DevOps


---

### 3️⃣ Commit README
```bash
git add README.md
git commit -m "Add project README documentation"
git push origin main
