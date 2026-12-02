# Highly Available Web App and Secure VPC on AWS

Hands-on project from the IPSR Solutions AWS Cloud Infrastructure Challenge, built in the Asia Pacific (Mumbai) region.

## What I built
**Phase 1 - High availability**
- Launch template (Amazon Linux 2023, t3.micro) with a User Data script that installs Apache and a `/health` page
- Target group with HTTP `/health` checks
- Internet-facing Application Load Balancer across two Availability Zones
- Auto Scaling Group: desired 2, min 2, max 4, ELB health checks
- Failure tests: stopped a server, watched the ASG replace it, and checked that AZ rebalancing works

**Phase 2 - Secure VPC (10.0.0.0/16)**
- 2 public and 2 private subnets across ap-south-1a and ap-south-1b
- Internet Gateway, NAT Gateway, public and private route tables
- Security groups (alb-sg -> app-sg, bastion-sg -> app-sg) and a Network ACL
- Bastion host with SSH access to a private server
- Troubleshooting: removed the NAT route, saw the timeout, restored it

## Architecture
Internet -> ALB (public subnets) -> web servers (private subnets, ASG) -> NAT Gateway -> Internet

## Repo contents
| Folder | What is inside |
|---|---|
| `report/` | Full PDF report with explanations |
| `screenshots/` | Numbered evidence screenshots, in report order |
| `scripts/` | User Data script and the PowerShell traffic watcher |

## What I learned
- Public vs private subnets, and why servers sit behind a load balancer
- Security groups (stateful) vs Network ACLs (stateless)
- How health checks and the Auto Scaling Group self-heal failures
- Connection draining and AZ rebalancing
- Account vCPU limits can block scaling

Author: Ananya M S
