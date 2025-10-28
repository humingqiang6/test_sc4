pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                sh 'echo "Performing build steps..."'
                // Example: sh 'mvn clean compile' or sh 'npm install && npm run build'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                sh 'echo "Running tests..."'
                // Example: sh 'mvn test' or sh 'npm test'
            }
        }
    }

    post {
        always {
            echo 'Pipeline completed.'
        }
    }
}