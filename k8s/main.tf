# 加载 K8s YAML
resource "kubernetes_manifest" "secret" {
  manifest = yamldecode(file("${path.module}/secret.yaml"))
}

resource "kubernetes_manifest" "postgres" {
  manifest = yamldecode(file("${path.module}/postgres-statefulset.yaml"))
}

resource "kubernetes_manifest" "ingress" {
  manifest = yamldecode(file("${path.module}/ingress.yaml"))
}