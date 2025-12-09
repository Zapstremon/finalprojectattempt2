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
                nexusPublisher(
    nexusInstanceId: 'nexus',
    nexusRepositoryId: 'maven-releases',
    packages: [
        [
            $class: 'MavenPackage',
            mavenAssetList: [
                [
                    classifier: '',
                    extension: 'jar',
                    filePath: 'app/target/demo-1.0.0.jar'
                ]
            ],
            mavenCoordinate: [
                groupId: 'com.example',
                artifactId: 'demo',
                version: '1.0.0'
            ]
        ]
    ]
)

            }
        }
    }
}
