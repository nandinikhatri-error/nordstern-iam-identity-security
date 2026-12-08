
# Nordstern GmbH – IAM & Identity Security Lab

## Project Overview

A simulated Identity and Access Management (IAM) environment demonstrating employee lifecycle management, access governance, and role-based access control.

The project models how an organization can manage employee identities and control access throughout the employee lifecycle.

## Project Objectives

- Simulate employee onboarding, role changes, and offboarding.
- Maintain a structured employee directory.
- Organize access through department-based groups.
- Validate account status and group membership.
- Generate access audit and security test reports.

## Technologies

- macOS
- Bash scripting
- CSV
- Git and GitHub

## Implemented Features

1. Employee directory management
2. User lookup automation
3. Employee onboarding (Joiner)
4. Employee role updates (Mover)
5. Employee offboarding (Leaver)
6. Department-based access groups
7. Simulated Role-Based Access Control (RBAC)
8. Active and inactive account validation
9. Automated access auditing
10. Security test reporting

## IAM Lifecycle

- **Joiner:** Create a new employee record with Active status.
- **Mover:** Update an employee's department or role.
- **Leaver:** Mark an employee account as Inactive.

## Access Control

Access checks evaluate:

- Whether the employee exists.
- Whether the account is Active.
- Whether the employee belongs to the required access group.

Inactive accounts and unauthorized group requests are denied.

## Security Testing

| Test Scenario | Result |
|---|---|
| Active employee with correct group membership | PASS |
| Inactive employee requesting group access | PASS |

See `reports/security_test_report.txt` for the documented test results.

## Project Structure

- `employees/` – Employee records
- `groups/` – Access group definitions
- `scripts/` – IAM automation scripts
- `reports/` – Audit and security test reports
- `documentation/` – Access policies

## Limitations

This is a simulated IAM lab using Bash and CSV files. It does not provision real operating-system accounts, integrate with Active Directory, or enforce actual system permissions.

## Author

**Nandini Khatri**

Cybersecurity | IAM | Identity Security

