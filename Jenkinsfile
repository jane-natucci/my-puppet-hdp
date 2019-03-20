pipeline {
    agent any

    stages {
        stage('Lint') {
            steps {
                echo 'Checking syntax..'

                sh 'puppet-lint manifests/'
            }
        }

        stage('Build') {
            steps {
                echo 'Building..'

                sh 'puppet module build .'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying....'
            }
        }
    }
}