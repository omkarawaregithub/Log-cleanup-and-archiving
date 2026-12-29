
# Log Cleanup Automation using Bash & Jenkins

## Project Overview

This project automates Linux server log management using a Bash script and Jenkins Pipeline.

It helps maintain disk space by compressing old log files and automatically deleting expired compressed logs.

## Technologies Used

- Linux (Ubuntu)
- Bash Shell Scripting
- Jenkins
- Git & GitHub
- Gzip
- Find & Du commands

## Project Features

1. Compresses `.log` files older than 3 days.
2. Deletes `.gz` files older than 30 days.
3. Displays cleanup execution date and time.
4. Reports the total size of the log directory.
5. Automates execution through Jenkins Pipeline.

## Project Structure

```text
log-cleanup-automation/
├── log-cleanup.sh
├── Jenkinsfile
└── README.md
```

## Setup Instructions

### 1. Clone the Repository

```bash
git clone  https://github.com/omkarawaregithub/-Log-cleanup-and-archiving.git
cd log-cleanup-automation
```

### 2. Give Execute Permission

```bash
chmod +x log-cleanup.sh
```

### 3. Run the Script

```bash
./log-cleanup.sh /var/log/myapp
```

If no directory is provided, the script uses `/var/log/myapp`.

### 4. Verify Execution

```bash
ls -lh /var/log/myapp
```

## Jenkins Integration

1. Open Jenkins Dashboard.
2. Create a new Pipeline Job.
3. Select Pipeline script from SCM.
4. Select Git as SCM.
5. Add your GitHub repository URL.
6. Set Script Path to `Jenkinsfile`.
7. Save and click Build with Parameters.
8. Provide the log directory and execute the pipeline.

## Automation Workflow

```text
GitHub Repository
       |
       v
Jenkins Pipeline
       |
       v
Execute Bash Script
       |
       v
Compress Logs Older Than 3 Days
       |
       v
Delete Compressed Logs Older Than 30 Days
       |
       v
Display Cleanup Report
```

## Important Notes

- Jenkins must have permission to access and modify the target log directory.
- Test the script on a test directory before using production logs.
- Deleted compressed logs cannot be recovered without a backup.
- Avoid storing sensitive credentials in the repository.

## Author

Omkar Aware

DevOps | Linux | Bash | Jenkins | AWS
