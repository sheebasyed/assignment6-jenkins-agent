pipeline {
    agent any

    options {
        timestamps()
    }

    environment {
        TF_DIR = 'infra'
        TF_IN_AUTOMATION = 'true'
        AZURE_SUBSCRIPTION_ACTIVE = 'false'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Validate Terraform') {
            steps {
                dir("${TF_DIR}") {
                    bat '''
                        terraform init -input=false
                        terraform fmt -check
                        terraform validate
                    '''
                }
            }
        }

        stage('Provision Azure VM') {
            steps {
                echo "AZURE_SUBSCRIPTION_ACTIVE=${AZURE_SUBSCRIPTION_ACTIVE}: Skipping live Azure apply because no active Azure subscription is available. Using local agent substitute for Jenkins agent setup."
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed: Terraform validated and no-subscription skip logged.'
        }
        failure {
            echo 'Pipeline failed. Check Console Output for details.'
        }
    }
}