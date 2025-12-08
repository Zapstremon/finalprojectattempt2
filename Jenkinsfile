pipeline {
    agent any

    stages {
        stage('Build Artifact') {
            steps {
                sh """
                    kubectl exec -it \$(kubectl get pod -l app=jenkins -o jsonpath='{.items[0].metadata.name}') \
                        -c maven -- mvn clean package -DskipTests
                """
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
                            artifactId: 'webapp',
                            classifier: '',
                            file: 'target/webapp-1.0.0.jar',
                            type: 'jar'
                        ]
                    ]
                )
            }
        }
    }
}
