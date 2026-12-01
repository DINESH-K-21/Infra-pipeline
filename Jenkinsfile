pipeline{
    agent any

    environment {
        ENV = "${env.BRANCH_NAME}"
        TF_WORKDIR = "environments/${env.BRANCH_NAME}"
    }

    stages{
        stage('checkout'){
            steps {
                git branch: "${env.BRANCH_NAME}", url: "https://github.com/DINESH-K-21/Infra-pipeline.git"
            }
        }

        stage('Terraform Init'){
            steps {
                dir("${TF_WORKDIR}"){
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Plan'){
            steps {
                dir("${TF_WORKDIR}"){
                    sh 'terraform plan -out=tfplan'
                    sh 'terraform show -no-color tfplan > tfplan.txt'
                    sh 'cat tfplan.txt'
                }
            }
        }

        stage('Approval'){
            /*
            when{
                expression { env.BRANCH_NAME == 'production' }
            }
            */
            steps {
                input message: 'Appprove Deployment to Production?', ok: 'Deploy'
            }
        }

        stage('Terraform Apply'){
            steps {
               dir("${TF_WORKDIR}"){
                    sh 'terraform apply -auto-approve tfplan'
                }
            }
        }
    }

    post {
        success {
            echo 'Terraform pipeline completed successfully!'
        }

        failure {
            echo 'Terraform pipeline failed!'
        }

    }
}