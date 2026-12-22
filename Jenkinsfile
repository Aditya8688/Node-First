pipeline{
    agent any 
    
    stages{
        stage("checkout"){
            steps{
                checkout scmGit(
                    branches: [[name: '*/main']],
                    extensions: [],
                    userRemoteConfigs: [[credentialsId: 'adi', url: 'https://github.com/Aditya8688/Node-First.git']])
            }
        }
        stage("install"){
            steps{
                sh "npm install"
            }
        }
        stage("run"){
            steps{
                sh "npm run"
            }
        }
        stage("compile"){
            steps{
                sh "npm run build"
            }
        }
        stage("test"){
            steps{
                sh "npm test"
            }
        }
        stage("package"){
            steps{
                sh "npm pack"
            }
        }
        stage("build image"){
            steps{
                sh """
                    docker rm -f node_cont-2
                    #docker rmi -f node_img:v1.0
                
                    docker build -t node_img:v1.2 .
                """
            }
        }
        stage("deploy"){
            steps{
                sh """
                    docker run -itd --name node_cont-2 -p 3333:3000 node_img:v1.2
                """
            }
        }
    }
}
