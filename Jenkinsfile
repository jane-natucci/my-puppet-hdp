pipeline {
    agent any

    stages {
        stage('Lint') {
            steps {
                sh 'whoami'
                sh 'ls -alh .'
                sh 'pwd'
                sh 'puppet-lint manifests/'
            }
        }

        stage('Build') {
            steps {
                echo 'Building..'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing..'
            }
        }
        stage('Deploy') {
            steps {
                echo 'Deploying....'
            }
        }
    }
}