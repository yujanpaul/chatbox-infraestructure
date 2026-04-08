# Chatbot Infrastructure

Terraform IaC for deploying the chatbot to AWS, plus a `docker-compose.yml` for local development.

## Local development

From this directory:

```bash
docker compose up --build
```

This builds the chatbot image from `../chatbot` and runs it on `http://localhost:8000`. Make sure `../chatbot/.env` exists.

## Terraform layout

```
terraform/
├── envs/
│   ├── dev/    # dev environment composition
│   └── prod/   # prod environment composition
└── modules/
    ├── network/      # VPC, subnets, security groups
    ├── ecr/          # container registry
    ├── ecs_service/  # ECS Fargate service for the chatbot API
    └── opensearch/   # vector store (for production RAG)
```

Modules are skeletons. Fill in resources before applying. To bootstrap:

```bash
cd terraform/envs/dev
cp terraform.tfvars.example terraform.tfvars   # edit values
terraform init
terraform plan
```

## Notes

- Remote state (S3 + DynamoDB lock) is stubbed in `backend.tf` — uncomment and configure when ready.
- Production should swap local Chroma for OpenSearch (or pgvector on RDS).
