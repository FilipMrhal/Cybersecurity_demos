#!/usr/bin/env bash
echo "=== Public S3 Bucket Enumeration ==="
echo ""
echo "NOTE: This demo requires a deliberately public test bucket in your AWS account."
echo "Do NOT run these against buckets you don't own!"
echo ""
echo "--- Step 1: Check if bucket is publicly listable ---"
echo 'curl -s -o /dev/null -w "%{http_code}" https://s3.amazonaws.com/YOUR-BUCKET/'
echo ""
echo "--- Step 2: List contents anonymously ---"
echo "aws s3 ls s3://YOUR-BUCKET/ --no-sign-request"
echo ""
echo "--- Step 3: Download a file ---"
echo "aws s3 cp s3://YOUR-BUCKET/users-export.csv . --no-sign-request"
echo ""
echo "--- Remediation: Block public access ---"
echo 'aws s3api put-public-access-block --bucket YOUR-BUCKET \'
echo '  --public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"'
