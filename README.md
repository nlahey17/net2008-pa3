# net2008-pa3

Turns an access log into a web page with one command building a Docker image, creating a stack with Terraform, configuring Nginx with Ansible, and checks that it was published.

**Prerequisites:** Docker Desktop, Terraform, Ansible (in a Python venv), and Python 3.

## Usage
```bash
./run.sh          # Build, apply, and check
./run.sh destroy  # Remove the stack
```
Open `http://localhost:8800` in your browser to check. Evidence of the last run is saved in `evidence/`.

