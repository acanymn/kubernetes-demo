set -e

NAME="kubernates-demo-api"

echo "Starting minikube..."
minikube start

echo "Changing minikube docker env.."
eval $(minikube docker-env)

echo "Building docker image..."
docker build -t $NAME .

echo "Run kubectl applies..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Check your kubectl pods..."
kubectl get pods 

echo "Check your kubectl services..."
kubectl get services

echo "Fetch the main service..."
kubectl get services $NAME-service

echo "Running service..."
minikube service $NAME-service