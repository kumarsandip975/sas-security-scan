# SAS Security Scan

![SAS Security Scan](https://github.com/kumarsandip975/sas-security-scan/actions/workflows/sas-scan.yaml/badge.svg)

A GitHub Actions workflow that scans SAS code for security vulnerabilities and code style on every push and pull request. Bad code fails the build and cannot merge.

## Why?
CodeQL and most SAST tools do not support SAS. SAS teams still need protection against hardcoded secrets and command execution. This project fills that gap with lightweight, custom rules, SASjs lint and Gitleaks.

## What it checks
### Custom security rules
- Hardcoded passwords: `password=`, `pwd=`, `db_password`
- Command execution: `X`, `CALL SYSTEM`, `SYSTASK`, `%sysexec`
- Hardcoded paths: `/home/`, `/data/`, `C:\`
- External access: `FILENAME ... URL`

### SASjs lint
- Doxygen header style (`/** ... **/`)
- Embedded passwords, banned strings, formatting and code style
- Strict mode: lint warnings fail the build

### Gitleaks
- Secrets in any file in the repository

## How it works
1. Developer pushes SAS code or opens a pull request
2. GitHub Actions runs `.github/workflows/sas-scan.yaml`
3. Custom grep rules scan all `.sas` files
4. SASjs lint checks code style
5. Gitleaks scans for secrets
6. Any finding = build fails with annotation on the exact line
7. Fix the code, push again, build passes

## Example
Bad code that fails:

    %let db_password = MySecret123;
    x 'rm -rf /tmp/test';

Fixed code that passes:

    /**
      Fixed example - secrets from environment, no commands
    **/
    %let db_user = %sysget(DB_USER);
    libname mydb oracle user="&db_user" authdomain=OracleAuth;

## Roadmap
- [x] Custom SAS security rules
- [x] SASjs lint integration (strict)
- [x] Gitleaks secrets scanning
- [ ] PROC SQL injection rules
- [ ] Hardcoded IP / email detection
- [ ] SARIF report for GitHub Security tab

## Author
Sandip Kumar - SAS Platform Administrator & DevOps Engineer, Leuven, Belgium.
