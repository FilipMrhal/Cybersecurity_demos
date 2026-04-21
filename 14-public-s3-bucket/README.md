# Demo 14: Public S3 Bucket Enumeration

## Overview

Demonstrates how misconfigured **public S3 buckets** can be discovered and their contents downloaded without any authentication.

## Threat

Public S3 buckets are one of the most common cloud misconfigurations. Attackers use automated tools to enumerate bucket names and download sensitive data (database dumps, user exports, backups, credentials).

## Prerequisites

- AWS CLI (`aws`)
- `curl`
- A deliberately public test bucket in **your own** AWS account

> **WARNING:** Never enumerate or download from S3 buckets you do not own. This is illegal.

## Steps

1. **Review the commands** (the script prints commands rather than executing them, since you need to substitute your own bucket name):
   ```bash
   bash attack.sh
   ```

2. Replace `YOUR-BUCKET` with your test bucket name and run the commands manually.

## Remediation

- Enable **S3 Block Public Access** at the account level.
- Use bucket policies that explicitly deny public access.
- Enable **AWS CloudTrail** and **S3 Access Logging** to detect unauthorized access.
- Use **AWS Config** rules to alert on public bucket creation.

## Key Takeaway

S3 buckets are private by default, but a single misconfigured policy can expose everything. Always enforce Block Public Access at the account level.
