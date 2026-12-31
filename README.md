# SAS Security Scan (Central)

![SAS Security Scan](https://github.com/kumarsandip975/sas-security-scan/actions/workflows/sas-scan.yaml/badge.svg)

Central reusable GitHub Actions workflow that scans SAS code for security vulnerabilities and code style. Developer repositories call this workflow on every pull request. Bad code fails the build and cannot merge.

## Why?
CodeQL and most SAST tools do not support SAS. SAS teams still need protection against hardcoded secrets and command execution. This project fills that gap with lightweight, custom rules, SASjs lint and Gitleaks.

## Central + Developer model
- **Central repo (this repo):** owns workflow, security rules and `.sasjslint` standards. One place to update.
- **Developer repos:** small caller workflow only, cannot change standards.
- Central workflow enforces central `.sasjslint`, overwriting any local copy during scan.

Developer repo caller (`.github/workflows/pr-check.yaml`):

    name: PR Check
    on: [pull_request, push]
    jobs:
      sas-scan:
        uses: kumarsandip975/sas-security-scan/.github/workflows/sas-scan.yaml@main
        secrets: inherit

Demo developer repo: https://github.com/kumarsandip975/sas-app-demo

## What it checks
### Custom security rules
- Hardcoded passwords: `password=`, `pwd=`, `db_password`
- Command execution: `X`, `CALL SYSTEM`, `SYSTASK`, `%sysexec`
- Hardcoded paths: `/home/`, `/data/`, `C:\`
- External access: `FILENAME ... URL`
- Comment lines (`/*`, `*`) are ignored to reduce false positives

### SASjs lint
- Configured via central `.sasjslint` (Doxygen header optional, `hasDoxygenHeader: false`)
- Embedded passwords, banned strings, formatting and code style
- Strict mode: `--fail-on warning`, lint warnings fail the build

### Gitleaks
- Secrets in any file in the repository

## How it works
1. Developer opens pull request in developer repo
2. Caller workflow calls central reusable workflow (`workflow_call`)
3. Central workflow checks out developer code + central lint config
4. Custom grep rules scan all `.sas` files
5. SASjs lint checks code style with central standards
6. Gitleaks scans for secrets
7. Any finding = build fails, PR blocked
8. Fix code, push again, build passes

## Example
Bad code that fails:

    %let db_password = MySecret123;
    x 'rm -rf /tmp/test';

Fixed code that passes:

    /* Fixed example - secrets from environment, no commands */
    %let db_user = %sysget(DB_USER);
    libname mydb oracle user="&db_user" authdomain=OracleAuth;

## Roadmap
- [x] Custom SAS security rules
- [x] SASjs lint integration (strict, configurable)
- [x] Gitleaks secrets scanning
- [x] Reusable central workflow for developer repos
- [ ] PROC SQL injection rules
- [ ] Hardcoded IP / email detection
- [ ] SARIF report for GitHub Security tab

## Author
Sandip Kumar - SAS Platform Administrator & DevOps Engineer, Leuven, Belgium.
