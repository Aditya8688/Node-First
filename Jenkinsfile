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
            post{
                success{
                    emailext(
                        to: "nimmalapudivenkatasaicharan@gmail.com",
                        subject: "Checkout Success - ${env.BUILD_NUMBER}",
                        body: """
                            Checkout success.
                        """
                        )
                }
                failure{
                    emailext(
                        to: "nimmalapudivenkatasaicharan@gmail.com",
                        subject: "Checkout Failure - ${env.BUILD_NUMBER}}",
                        body: """
                            Hello,
                            
                            Checkout failed, pls resolve the issue.
                            
                        """
                        )
                }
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
            post{
                    success{
                        emailext(
                            to: "nimmalapudivenkatasaicharan@gmail.com",
                            subject: "Test Success - ${env.BUILD_NUMBER}",
                            body: """
                                Test success.
                            """
                            )
                    }
                    failure{
                        emailext(
                            to: "nimmalapudivenkatasaicharan@gmail.com",
                            subject: "Test Failure - ${env.BUILD_NUMBER}}",
                            body: """
                                Hello,
                                
                                Test failed, pls resolve the issue.
                                
                            """
                            )
                    }
            }
            
        }
        stage("package"){
            steps{
                sh "npm pack"
            }
            post{
                    success{
                        emailext(
                            to: "nimmalapudivenkatasaicharan@gmail.com",
                            subject: "Package Success - ${env.BUILD_NUMBER}",
                            body: """
                                Package success.
                            """
                            )
                    }
                    failure{
                        emailext(
                            to: "nimmalapudivenkatasaicharan@gmail.com",
                            subject: "Package Failure - ${env.BUILD_NUMBER}}",
                            body: """
                                Hello,
                                
                                Package failed, pls resolve the issue.
                                
                            """
                            )
                    }
            }
        
        }
        stage("build image"){
            steps{
                sh """
                    docker rm -f node_cont-2
                    docker rmi -f node_img:v1.2
                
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
            post{
                    success{
                        emailext(
                            to: "nimmalapudivenkatasaicharan@gmail.com",
                            subject: "Deploy Success - ${env.BUILD_NUMBER}",
                            body: """
                                Deploy success.
                            """
                            )
                    }
                    failure{
                        eamilext(
                            to: "nimmalapudivenkatasaicharan@gmail.com",
                            subject: "Deploy Failure - ${env.BUILD_NUMBER}}",
                            body: """
                                Hello,
                                
                                Deploy failed, pls resolve the issue.
                                
                            """
                            )
                    }
            }
            
        }
    }
    post{
        success{
            emailext(
                to: "nimmalapudivenkatasaicharan@gmail.com",
                subject: "Build Success - ${env.BUILD_NUMBER}",
                body: """
                    Hello, 
                    
                    Jenkins email configuration is working!
                    
                    Job Name: ${env.JOB_NAME}
                    Build Number: ${env.BUILD_NUMBER}
                    Build URL: ${env.BUILD_URL}
                    
                    Regards,
                    Team.
                """
                )
        }
        failure{
            emailext(
                to: "nimmalapudivenkatasaicharan@gmail.com",
                subject: "Build Failure - ${env.BUILD_NUMBER}}",
                body: """
                    Hello,
                    
                    Jenkins Build has been failed.
                    
                    Job: ${env.JOB_NAME}
                    Build Number: ${env.BUILD_NUMBER}
                    
                    Please resolve ASAP.
                    
                    Regards,
                    Team.
                """
                )
        }
    }
}
