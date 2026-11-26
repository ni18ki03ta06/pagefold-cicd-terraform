pipeline {
    agent any

    environment {
        // Replace with the EC2 public IP printed by `terraform output public_ip`
        EC2_IP   = '16.176.216.103'
        EC2_USER = 'ec2-user'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build / Validate') {
            steps {
                sh '''
                    for f in index.html shelves.html visit.html style.css; do
                      test -f "$f" || { echo "Missing required file: $f"; exit 1; }
                    done
                    echo "All required website files are present"
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    for f in *.html; do
                      grep -qi "<title>" "$f" || { echo "No <title> in $f"; exit 1; }
                    done
                    for l in $(grep -oh 'href="[a-z]*\\.html"' *.html | sed 's/href="//;s/"//' | sort -u); do
                      test -f "$l" || { echo "Broken link: $l"; exit 1; }
                    done
                    echo "HTML title and internal link checks passed"
                '''
            }
        }

        stage('Deploy to EC2') {
            steps {
                sshagent(['ec2-ssh']) {
                    sh '''
                        ssh -o StrictHostKeyChecking=no ${EC2_USER}@${EC2_IP} "mkdir -p /tmp/site"
                        scp -o StrictHostKeyChecking=no -r *.html *.css images ${EC2_USER}@${EC2_IP}:/tmp/site/
                        ssh -o StrictHostKeyChecking=no ${EC2_USER}@${EC2_IP} "sudo cp -r /tmp/site/* /usr/share/nginx/html/ && sudo systemctl restart nginx"
                    '''
                }
            }
        }
    }

    post {
        success { echo "Deployed: http://${EC2_IP}" }
        failure { echo 'Pipeline failed. Check the stage logs above.' }
    }
}
