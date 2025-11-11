# Установка minikube (официальный способ — через прямую загрузку бинарника)
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
rm minikube-linux-amd64

minikube version
# Должно быть что-то вроде: minikube version: v1.35.0

minikube start --driver=docker

minikube status
# Должно быть:
# minikube
# type: Control Plane
# host: Running
# kubelet: Running
# apiserver: Running
# kubeconfig: Configured


kubectl cluster-info
# Kubernetes control plane is running at https://...


sudo apt update && sudo apt install -y kubectl
# ИЛИ (лучше — актуальная версия):
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl


minikube image load testapp


minikube ssh docker images
# Вывод должен содержать:
# testapp   latest   <ID>   ...



kubectl apply -f pod.yaml


kubectl get pods
# NAME           READY   STATUS      RESTARTS   AGE
# testapp-pod    0/1     Completed   0          10s


kubectl delete pod testapp-pod

minikube stop
# Или полностью удалить кластер:
minikube delete
