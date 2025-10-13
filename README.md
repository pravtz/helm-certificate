# giropops-senhas Helm Chart

Este é um chart Helm para o gerador de senhas do sistema GiroPOPS. Ele inclui a configuração para a aplicação principal e um serviço Redis.

## Estrutura do Chart

```
giropops-senhas/
├── Chart.yaml
├── values.yaml
└── templates/
    ├── _helpers.tpl
    ├── database.yaml
    ├── deployment.yaml
    ├── observability.yaml
    └── service.yaml
```

## Instalação

Para instalar este chart, use o seguinte comando:

```bash
helm install giropops-senhas ./giropops-senhas
```

## Valores Configuráveis

Os valores padrão podem ser encontrados em `values.yaml`. Aqui estão alguns dos principais valores que você pode configurar:

### Deployments

- **giropops-senhas**
  - `name`: Nome da aplicação.
  - `labels`: Rótulos para identificação.
  - `replicas`: Número de réplicas (padrão: 1).
  - `container.image`: Imagem do container (padrão: `pravtz/giropops-senhas:0.1.0`).
  - `resources`: Configurações de recursos (requests e limits).
  - `environment`: Variáveis de ambiente (ex: `REDIS_HOST`).

- **redis**
  - `name`: Nome do serviço Redis.
  - `container.image`: Imagem do Redis (padrão: `redis`).
  - `replicas`: Número de réplicas (padrão: 1).

### Services

- **giropops-senhas**
  - `type`: Tipo de serviço (padrão: `ClusterIP`).
  - `port`: Porta exposta (padrão: 5000).

- **redis**
  - `type`: Tipo de serviço (padrão: `ClusterIP`).
  - `port`: Porta exposta (padrão: 6379).

### Observability

- `logging`: Habilitar logging (padrão: `true`).
- `metrics`: Habilitar métricas (padrão: `true`).

### Databases

- Configurações para o banco de dados MySQL.

## Exemplo de Configuração

Você pode personalizar a instalação do chart passando um arquivo de valores:

```yaml
deployments:
  giropops-senhas:
    replicas: 3
    container:
      image: my-custom-image:latest
```

E instale com:

```bash
helm install giropops-senhas ./giropops-senhas -f my-values.yaml
```

## Contribuição

Contribuições são bem-vindas! Sinta-se à vontade para abrir um pull request ou relatar problemas.

## Licença

Este projeto está licenciado sob a MIT License - veja o arquivo [LICENSE](LICENSE) para mais detalhes.