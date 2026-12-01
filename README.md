#net2008-pa3
Turns an access log into a web page, with one command building a docker image, creating a stack with Terraform, configuring nginx with Ansible, and checks that it was published. 

Docker Desktop, Terraform, Ansible (in a Python venv) and Python 3 must be installed. 

Run it with: 
    ./run.sh destroy #to remove the stack
    ./run.sh #to build, apply, and check
Open http://localhost:8800

Evidence of last run is in evidence/
