#!/usr/bin/env python3
"""
Simple dynamic inventory that reads Terraform outputs JSON written to
`terraform/terraform_outputs.json` and emits an Ansible inventory mapping.

Usage example (after `terraform apply`):

  terraform output -json > terraform/terraform_outputs.json
  ansible-playbook -i ansible/dynamic_inventory.py ansible/playbook.yml

This script expects outputs named `app_public_ip` and `rds_endpoint`.
"""
import json
import os
import sys

OUT_PATH = os.path.join(os.path.dirname(__file__), '..', 'terraform', 'terraform_outputs.json')

def main():
    if not os.path.exists(OUT_PATH):
        print(json.dumps({"_meta": {"hostvars": {}}}))
        sys.exit(0)

    with open(OUT_PATH) as f:
        data = json.load(f)

    inventory = {"_meta": {"hostvars": {}}}
    app_ips = []

    app_ip = data.get('app_public_ip', {}).get('value')
    if app_ip:
        # If it's a list, use it; else single value
        if isinstance(app_ip, list):
            app_ips = app_ip
        else:
            app_ips = [app_ip]

    inventory['app'] = {"hosts": app_ips}

    rds = data.get('rds_endpoint', {}).get('value')
    if rds:
        inventory['db'] = {"hosts": [rds]}

    print(json.dumps(inventory))

if __name__ == '__main__':
    main()
