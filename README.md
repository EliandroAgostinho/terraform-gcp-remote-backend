📘  Criando um Backend Remoto com Terraform (GCP)

Visão Geral

Este repositório contém o laboratório “Criando um Backend Remoto”, onde o objetivo é configurar o Terraform para armazenar o estado num bucket do Google Cloud Storage (GCS).
Durante o lab, o ficheiro main.tf sofre alterações progressivas — primeiro define recursos locais, depois adiciona o backend remoto, e finalmente valida o fluxo completo.

Este repositório guarda o estado final do ficheiro, mas o foco do lab é o processo de configuração.

Arquitetura dos Recursos

Terraform State (remoto)
        ↓
Google Cloud Storage Bucket


Estrutura do Projeto

terraform-gcp-remote-backend/
└── main.tf


Conteúdo do Lab

  -O ficheiro main.tf passa por três fases:
  
  -Configuração inicial do provider
  
  -Criação do bucket GCS
  
  -Ativação do backend remoto
  
  * backend "gcs" { bucket = "...", prefix = "terraform/state" }
    
  O resultado final é um ambiente Terraform totalmente funcional com estado remoto.


Como Executar

Inicializar -> terraform init
Validar -> terraform plan
Aplicar -> terraform apply
Destruir -> terraform destroy



Aprendizados

  -Como configurar um backend remoto no Terraform
  
  -Como mover o estado local para o GCS
  
  -Como garantir consistência entre execuções
  
  -Como trabalhar com buckets e providers no Google Cloud

