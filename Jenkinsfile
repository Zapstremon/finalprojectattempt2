pipeline {
    agent {
        kubernetes {
            yaml """
apiVersion: v1
kind: Pod
spec:
  containers:
  - name: maven
    image: maven:3.9.6-eclipse-temurin-17
    command:
    - cat
    tty: true
"""
            defaultContainer 'maven'
        }
    }

    stages {
        stage('Build Artifact') {
            steps {
                container('maven') {
                    sh '''
			cd app
			mvn clean package -DskipTests
		'''
                }
            }
        }

        stage('Upload to Nexus') {
    steps {
		withCredentials([usernamePassword(credentialsId: 'nexus-creds', usernameVariable: 'NEXUS_USER', passwordVariable: 'NEXUS_PASS')]) {
        sh '''
            curl -v -u $NEXUS_USER:$NEXUS_PASS \
            --upload-file app/target/demo-1.0.0.jar \
            "http://nexus-service:8081/repository/maven-releases/com/example/demo/1.0.0/demo-1.0.0.jar"
        '''
		}
    }
}

    }
}
