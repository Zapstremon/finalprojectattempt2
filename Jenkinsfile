pipeline {
    agent any

    environment {
        MAVEN_OPTS = "-Dmaven.test.failure.ignore=true"
        NEXUS_URL = "http://nexus-service:8081"
        NEXUS_REPO = "maven-releases"
        NEXUS_CREDENTIALS_ID = "nexus-creds"
        APP_VERSION = "1.0.0"
        GROUP_ID = "com.example"
        ARTIFACT_ID = "demo"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Publish to Nexus') {
            steps {
                withCredentials([usernamePassword(credentialsId: "${NEXUS_CREDENTIALS_ID}",
                                                 usernameVariable: 'NEXUS_USER',
                                                 passwordVariable: 'NEXUS_PASS')]) {
                    sh """
                    mvn deploy -DskipTests \\
                      -Dnexus.user=$NEXUS_USER \\
                      -Dnexus.pass=$NEXUS_PASS \\
                      -Dnexus.url=$NEXUS_URL
                    """
                }
            }
        }
    }
}

