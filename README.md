# BookBazaar - DevOps Automation using Ansible

## 1. Project Overview
BookBazaar is an online bookstore deployment project demonstrating DevOps automation using Ansible. It automates web server configuration, homepage deployment and database setup.

## 2. Objectives
- Automate server configuration using Ansible.
- Install and configure Nginx.
- Deploy the BookBazaar homepage.
- Install and configure MariaDB.
- Create a database and database user.
- Demonstrate idempotency.

## 3. Technologies Used
- Operating System: Ubuntu on WSL2
- Automation Tool: Ansible
- Web Server: Nginx
- Database: MariaDB
- Database Library: Python PyMySQL
- Version Control: Git

## 4. Project Architecture
Ansible runs locally and configures the required services.

Ansible -> Nginx -> BookBazaar Homepage
Ansible -> MariaDB -> BookBazaar Database

## 5. Project Structure
- ansible.cfg
- inventory.ini
- site.yml
- README.md
- .gitignore
- group_vars/
- templates/

## 6. Execution
1. Check Ansible: ansible --version
2. Check syntax: ansible-playbook site.yml --syntax-check
3. Execute: ansible-playbook site.yml
4. Open website: http://localhost

## 7. Verification
- Nginx website verification
- MariaDB database verification
- Database user verification
- Ansible idempotency test

## 8. Idempotency Result
Second execution:
- Successful tasks: 15
- Changed tasks: 0
- Failed tasks: 0

## 9. Conclusion
The project successfully demonstrates infrastructure automation using Ansible, Nginx and MariaDB. The second successful execution with zero changes demonstrates idempotency.


