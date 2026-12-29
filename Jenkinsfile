
pipeline {
    agent any

    parameters {
        string(
            name: 'LOG_DIR',
            defaultValue: '/var/log/myapp',
            description: 'Linux log directory to clean'
        )
    }

    options {
        timestamps()
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Repository checkout completed.'
            }
        }

        stage('Validate Script') {
            steps {
                sh '''
                    echo "Checking Bash script..."

                    test -f log-cleanup.sh

                    chmod +x log-cleanup.sh

                    bash -n log-cleanup.sh

                    echo "Bash syntax validation successful."
                '''
            }
        }

        stage('Validate Log Directory') {
            steps {
                sh '''
                    echo "Checking log directory..."

                    if [ ! -d "$LOG_DIR" ]; then
                        echo "ERROR: Log directory does not exist."
                        exit 1
                    fi

                    echo "Log directory: $LOG_DIR"
                '''
            }
        }

        stage('Execute Log Cleanup') {
            steps {
                sh '''
                    echo "Starting log cleanup..."

                    ./log-cleanup.sh "$LOG_DIR"

                    echo "Log cleanup completed successfully."
                '''
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Log cleanup pipeline completed.'
        }

        failure {
            echo 'FAILED: Please check Jenkins console output.'
        }

        always {
            echo 'Log cleanup pipeline execution finished.'
        }
    }
}
