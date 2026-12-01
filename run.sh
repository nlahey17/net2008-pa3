#!/usr/bin/env bash
set  -euo pipefail

#run from repository root
cd "$(dirname "$0")"
mkdir -p evidence

TASK=${1:-run} #checks for arguments, if no arguments are present then run

# make run.sh destroy remove the stack so the next run is from scratch
if [ "$TASK" = "destroy" ]; then 
    cd infra
    terraform init
    terraform destroy -auto-approve
    exit 0
fi

# Build docker image from app/
docker build -t net2008-pa3:1.0 ./app

#create stack from terraform
cd infra 
terraform init
terraform apply -auto-approve 2>&1 | tee ../evidence/terraform_apply.txt

#read values from the terraform output
STUDENT_ID=$(terraform output -raw student_id_last4)
REPORT_URL=$(terraform output -raw report_url)

#run ansible playbook twice
cd ../ansible
ansible-playbook -i inventory.ini site.yml -e student_id_last4=$STUDENT_ID
ansible-playbook -i inventory.ini site.yml -e student_id_last4=$STUDENT_ID 2>&1 | tee ../evidence/ansible_run2.txt

#check report and save evidence
cd ..
python3 tools/check_report.py $REPORT_URL 2>&1 | tee evidence/check_report.txt

#save the summary file
curl -s $REPORT_URL/summary.json > evidence/summary.json

echo "Run finished, open $REPORT_URL"
