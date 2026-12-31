# SAS Security Scan

![SAS Security Scan](https://github.com/kumarsandip975/sas-security-scan/actions/workflows/sas-scan.yaml/badge.svg)

A GitHub Actions workflow that scans SAS code for security vulnerabilities on every push and pull request. Bad code fails the build and cannot merge.

## Why?
CodeQL and most SAST tools do not support SAS. SAS teams still need protection against hardcoded secrets and command execution. This project fills that gap with lightweight, custom rules.

## What it checks
- Hardcoded passwords: `password=`, `pwd=`, `db_password`
- Command execution: `X`, `CALL SYSTEM`, `SYSTASK`, `%sysexec`
- Hardcoded paths: `/home/`, `/data/`, `C:\`
- External access: `FILENAME ... URL`
- Secrets in any file, via Gitleaks

## How it works
1. Developer pushes SAS code or opens a pull request
2. GitHub Actions runs `.github/workflows/sas-scan.yaml`
3. Custom grep rules scan all `.sas` files, Gitleaks scans for secrets
4. Any finding = build fails with annotation on the exact line
5. Fix the code, push again, build passes

## Example
Bad code that fails:

    %let db_password = MySecret123;
    x 'rm -rf /tmp/test';

Fixed code that passes:

    %let db_user = %sysget(DB_USER);
    libname mydb oracle user="&db_user" authdomain=OracleAuth;

## Roadmap
- [ ] SASjs lint integration
- [ ] PROC SQL injection rules
- [ ] Hardcoded IP / email detection
- [ ] SARIF report for GitHub Security tab

## Author
Sandip Kumar - SAS Platform Administrator & DevOps Engineer, Leuven, Belgium.
