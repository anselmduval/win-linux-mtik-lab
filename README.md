# Win-Linux-MikroTik Lab Automation

This repository contains the infrastructure and configurations needed to deploy a lab setup that includes MikroTik networking equipment, an Ubuntu/Squid-based proxy server, and an Active Directory domain controller (Windows Server 2019).

## Project Architecture
- **Router (MikroTik):** Network traffic management, L2TP/IPsec VPN, firewall, and NAT.
- **Proxy (Ubuntu):** Traffic filtering via Squid Proxy (in a Docker container).
- **Domain Controller (Windows Server 2019):** Active Directory (`lab.local`) for user management and DNS.

## Repository Structure
```text
├── configs/            # Configuration files (MikroTik .rsc, Squid .conf)
├── docker/             # docker-compose.yaml for services
├── scripts/            # Bash scripts for deployment automation
├── docs/               # Technical documentation and specifications
└── README.md           # This file