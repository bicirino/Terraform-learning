# Terraform + LocalStack

O LocalStack é compartilhado pelos exemplos deste repositório e sua configuração fica na raiz. Os arquivos Terraform e os ajustes específicos de cada exercício permanecem nas respectivas pastas, como `2`.

## Pré-requisitos

- Docker Desktop em execução
- Terraform instalado
- Uma conta LocalStack e um Auth Token. A inicialização atual do LocalStack para AWS requer autenticação.

## Subir o LocalStack

No PowerShell, a partir da raiz do repositório:

```powershell
Copy-Item .env.example .env
```

Edite `.env` e preencha `LOCALSTACK_AUTH_TOKEN` com seu token. O arquivo está no `.gitignore`; não o adicione ao Git.

Inicie o serviço e confirme que está saudável:

```powershell
docker compose up -d
Invoke-RestMethod http://localhost:4566/_localstack/health
```

## Aplicar o exemplo `2`

O LocalStack fica na raiz, mas o Terraform deve ser executado na pasta do exemplo:

```powershell
Set-Location .\2
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```

Confirme `yes` no `terraform apply`. O `instance_id` deve aparecer nos outputs. Para usar outra AMI disponível no LocalStack:

```powershell
terraform plan -var="ami_id=ami-<ID>"
terraform apply -var="ami_id=ami-<ID>"
```

## Limpar

Remova os recursos do exemplo antes de parar o serviço:

```powershell
Set-Location .\2
terraform destroy
Set-Location ..
docker compose down
```

O Compose configura `EC2_VM_MANAGER=mock`: o LocalStack simula os recursos e não inicia um sistema operacional para a instância. Executar a instância como container Docker requer um plano LocalStack compatível com o Docker VM manager; nesse caso, altere `EC2_VM_MANAGER` para `docker` e monte `/var/run/docker.sock` no serviço.
