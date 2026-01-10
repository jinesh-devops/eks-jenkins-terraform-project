pipeline {

  agent any



  environment {

    AWS_REGION = "us-east-1"

    CLUSTER_NAME = "demo-eks"

    ECR_REPO = "<ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/hello-app"

    IMAGE_TAG = "${BUILD_NUMBER}"

  }



  stages {



    stage('Checkout') {

      steps {

        checkout scm

      }

    }



    stage('Build Docker Image') {

      steps {

        sh 'docker build -t hello-app:$IMAGE_TAG .'

      }

    }



    stage('Security Scan - Trivy') {

      steps {

        sh '''

          trivy image \

          --severity HIGH,CRITICAL \

          --exit-code 1 \

          hello-app:$IMAGE_TAG

        '''

      }

    }



    stage('Push to ECR') {

      steps {

        sh '''

          aws ecr get-login-password --region $AWS_REGION | \

          docker login --username AWS --password-stdin $ECR_REPO



          docker tag hello-app:$IMAGE_TAG $ECR_REPO:$IMAGE_TAG

          docker push $ECR_REPO:$IMAGE_TAG

        '''

      }

    }



    stage('Deploy to EKS') {

      steps {

        sh '''

          aws eks update-kubeconfig --region $AWS_REGION --name $CLUSTER_NAME

          sed -i "s|IMAGE_PLACEHOLDER|$ECR_REPO:${IMAGE_TAG}|" k8s/deployment.yaml

          kubectl apply -f k8s/

        '''

      }

    }

  }

}

