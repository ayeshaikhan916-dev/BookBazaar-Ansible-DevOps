pipeline {
    agent any

    stages {

        stage('Source Code Integration') {
            steps {
                checkout scm
                echo 'BookBazaar source code downloaded from GitHub'
            }
        }

        stage('Build') {
            steps {
                sh '''
                    mkdir -p build
                    cp app/index.html build/index.html
                    echo "Build completed successfully"
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    test -s build/index.html
                    grep -q "BookBazaar" build/index.html
                    echo "Application test passed"
                '''
            }
        }

        stage('Terraform Provisioning') {
            steps {
                dir('terraform') {
                    sh '''
                        terraform init
                        terraform validate
                        terraform apply -auto-approve
                    '''
                }
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    cp build/index.html /var/www/bookbazaar/index.html
                    curl -f http://localhost
                    echo "BookBazaar deployed successfully"
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'CI/CD Pipeline failed. Check the console output.'
        }
    }
}
