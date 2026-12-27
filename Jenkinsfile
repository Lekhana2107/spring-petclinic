pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                git branch: 'develop', url: 'https://github.com/Lekhana2107/spring-petclinic.git'
            }
        }
        stage('Build') {
            steps {
                sh './mvnw -B -DskipTests package'
            }
        }
        stage('Test') {
            steps {
                sh './mvnw -B test -Dspring.cache.type=simple'
            }
            post {
                always {
                    junit 'target/surefire-reports/*.xml'
                }
            }
        }
        stage('Docker Build') {
            steps {
                sh "docker build -t petclinic:${BUILD_NUMBER} ."
            }
        }
        stage('Docker Push') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'DH_USER', passwordVariable: 'DH_TOKEN')]) {
                    sh '''
                        echo "$DH_TOKEN" | docker login -u "$DH_USER" --password-stdin
                        docker tag petclinic:$BUILD_NUMBER $DH_USER/petclinic:$BUILD_NUMBER
                        docker push $DH_USER/petclinic:$BUILD_NUMBER
                    '''
                }
            }
        }
    }
}
