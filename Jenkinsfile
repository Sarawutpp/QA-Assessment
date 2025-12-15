pipeline {
    agent any

    tools {
        python 'Python3'
    }

    stages {
        stage('Checkout Code From Git') {
            steps {
                echo "Checking out source code..."
                git branch: 'main', url: 'https://github.com/your-username/assessment-repo.git'
            }
        }

        stage('Install Dependencies') {
            steps {
                echo "Installing dependencies..."
                sh '''
                    python3 -m pip install --upgrade pip
                    pip install -r requirements.txt
                '''
            }
        }

        stage('Run Test Automate') {
            steps {
                echo "Running Robot Framework tests..."
                sh '''
                    python3 -m robot -d results tests/
                '''
            }
        }

        stage('Send Result To Jenkins') {
            steps {
                echo "Publishing Robot Reports..."
                step([
                    $class: 'RobotPublisher',
                    outputPath: 'results',
                    outputFileName: 'output.xml',
                    reportFileName: 'report.html',
                    logFileName: 'log.html',
                    passThreshold: 100,
                    unstableThreshold: 80
                ])

                archiveArtifacts artifacts: 'results/**/*.*', fingerprint: true
            }
        }
    }

    post {
        always {
            echo "Cleaning workspace..."
            cleanWs()
        }
    }
}
