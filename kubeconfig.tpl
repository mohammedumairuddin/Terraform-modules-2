apiVersion: v1
kind: Config
clusters:
- name: ${cluster_name}
  cluster:
    server: ${cluster_endpoint}
    certificate-authority-data: ${ca_data}
contexts:
- name: ${cluster_name}
  context:
    cluster: ${cluster_name}
    user: aws
current-context: ${cluster_name}
users:
- name: aws
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1beta1
      command: aws
      args:
        - "eks"
        - "get-token"
        - "--region"
        - "${region}"
        - "--cluster-name"
        - "${cluster_name}"
