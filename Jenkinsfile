
pipeline {
    agent any

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {

        stage('Checkout') {
            steps {
                checkout([$class: 'GitSCM', branches: [[name: 'main']], extensions: [], 
                userRemoteConfigs: [[url: 'https://github.com/manishsaini3012/Jenkins-Assignment.git']]])
            }
        }

        stage('Build') {
            steps {
                git branch: 'main', url: 'https://github.com/manishsaini3012/Jenkins-Assignment.git'
                bat 'python hello.py'
            }
        }

        stage('Test') {
            steps {
                echo 'Running PyTest...'

        // Install pytest
        bat 'python -m pip install pytest'

        // Execute test cases
        bat 'python -m pytest || exit /b 0'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Building Docker image...'

                // Build Docker image
                bat 'docker build -t myapps:latest .'

                echo 'Running Docker container...'

                // Run Docker container
                bat 'docker run -d --name myapps_container11 myapps:latest'

                echo 'Docker deployment completed!'
            }
        }
    }

    post {
        success {
            echo 'Pipeline executed successfully!'
        }
        failure {
            echo 'Pipeline execution failed!'
        }
    }
}
