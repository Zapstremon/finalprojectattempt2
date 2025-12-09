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
                nexusArtifactUploader(
                    nexusVersion: 'nexus3',
                    protocol: 'http',
                    nexusUrl: 'nexus-service:8081',
                    groupId: 'com.example',
                    version: '1.0.0',
                    repository: 'maven-releases',
                    credentialsId: 'nexus-creds',
                    artifacts: [
                        [
                            artifactId: 'demo',
                            classifier: '',
                            file: 'app/target/demo-1.0.0.jar',
                            type: 'jar'
                        ]
                    ]
                )
            }
        }
    }
}
