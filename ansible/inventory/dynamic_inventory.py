#!/usr/bin/env python3

import json
import subprocess
import sys


def get_inventory():
    try:
        result = subprocess.run(
            ["terraform", "output", "-json"],
            capture_output=True,
            text=True,
            check=True
        )
    except subprocess.CalledProcessError as e:
        print(json.dumps({"app_servers": {"hosts": []}, "_meta": {"hostvars": {}}}))
        sys.exit(1)
    except FileNotFoundError:
        print(json.dumps({"app_servers": {"hosts": []}, "_meta": {"hostvars": {}}}))
        sys.exit(1)

    try:
        terraform_outputs = json.loads(result.stdout)
        node_ips = terraform_outputs["node_ips"]["value"]
    except (json.JSONDecodeError, KeyError) as e:
        print(json.dumps({"app_servers": {"hosts": []}, "_meta": {"hostvars": {}}}))
        sys.exit(1)

    inventory = {
        "app_servers": {
            "hosts": node_ips
        },
        "_meta": {
            "hostvars": {ip: {} for ip in node_ips}
        }
    }

    return inventory


if __name__ == "__main__":
    inventory = get_inventory()
    print(json.dumps(inventory, indent=2))