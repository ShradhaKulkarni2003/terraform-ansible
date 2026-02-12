pipeline {
    agent any

    environment {
        AWS_DEFAULT_REGION = "us-east-1"
    }

    stages {

        stage('Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com/<your-username>/<repo>.git'
            }
        }

        stage('Terraform Init') {
            steps {
                dir('terraform/environments/dev') {
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('terraform/environments/dev') {
                    sh 'terraform plan'
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('terraform/environments/dev') {
                    sh 'terraform apply -auto-approve'
                }
            }
        }

        stage('Configure EC2 using Ansible') {
            steps {
                dir('ansible') {
                    sh 'ansible-playbook -i inventory.ini install-python.yml'
                    sh 'ansible-playbook -i inventory.ini install-java.yml'
                    sh 'ansible-playbook -i inventory.ini install-tomcat.yml'
                }
            }
        }
    }
}
