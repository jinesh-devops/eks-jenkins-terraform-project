pipeline {

  agent any

  environment {
    AWS_REGION  = "us-east-1"
    CLUSTER_NAME = "demo-eks"
    ECR_REPO_NAME = "hello-app"
    IMAGE_TAG = "${BUILD_NUMBER}"
  }

  stages {

    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Resolve AWS Account & ECR URL') {
      steps {
        script {
          AWS_ACCOUNT_ID = sh(
            script: "aws sts get-caller-identity --query Account --output text",
            returnStdout: true
          ).trim()

          ECR_REPO = "${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO_NAME}"

          env.ECR_REPO = ECR_REPO
        }
      }
    }

    stage('Build Docker Image') {
      steps {
        sh 'docker build -t ${ECR_REPO_NAME}:${IMAGE_TAG} .'
      }
    }

    stage('Security Scan - Trivy') {
      steps {
        sh '''
          trivy image \
          --severity HIGH,CRITICAL \
          --exit-code 1 \
          ${ECR_REPO_NAME}:${IMAGE_TAG}
        '''
      }
    }

    stage('Push to ECR') {
      steps {
        sh '''
          aws ecr get-login-password --region ${AWS_REGION} | \
          docker login --username AWS --password-stdin ${ECR_REPO}

          docker tag ${ECR_REPO_NAME}:${IMAGE_TAG} ${ECR_REPO}:${IMAGE_TAG}
          docker push ${ECR_REPO}:${IMAGE_TAG}
        '''
      }
    }

    stage('Deploy to EKS') {
      steps {
        sh '''
          aws eks update-kubeconfig --region ${AWS_REGION} --name ${CLUSTER_NAME}
          sed -i "s|IMAGE_PLACEHOLDER|${ECR_REPO}:${IMAGE_TAG}|" k8s/deployment.yaml
          kubectl apply -f k8s/
        '''
      }
    }
  }
}

