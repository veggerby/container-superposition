# Overlay Reference

> **Auto-generated from `overlays.yml`** - Do not edit manually!

This document provides a comprehensive reference for all available overlays in container-superposition.

## Table of Contents

- [Language Overlays](#language-overlays)
- [Database Overlays](#database-overlays)
- [Observability Overlays](#observability-overlays)
- [Cloud Tool Overlays](#cloud-tool-overlays)
- [Dev Tool Overlays](#dev-tool-overlays)

## Language Overlays

### .NET (`dotnet`)

.NET 10 SDK with C# DevKit

| Property      | Value                                   |
| ------------- | --------------------------------------- |
| **Category**  | language                                |
| **Conflicts** | `mysql`, `redpanda`, `otel-demo-nodejs` |
| **Tags**      | `language`, `dotnet`, `csharp`          |

### Bun (`bun`)

Bun runtime - faster JavaScript runtime and package manager

| Property      | Value                                                            |
| ------------- | ---------------------------------------------------------------- |
| **Category**  | language                                                         |
| **Conflicts** | `grafana`, `open-webui`, `mysql`, `redpanda`, `otel-demo-nodejs` |
| **Tags**      | `language`, `bun`, `javascript`, `typescript`                    |
| **Ports**     | 3000, 8080                                                       |

### Go (`go`)

Go latest stable with gopls and delve debugger

| Property      | Value                                                                  |
| ------------- | ---------------------------------------------------------------------- |
| **Category**  | language                                                               |
| **Conflicts** | `mysql`, `redpanda`, `mongodb`, `otel-demo-nodejs`, `otel-demo-python` |
| **Tags**      | `language`, `go`, `golang`                                             |
| **Ports**     | 8080, 8081                                                             |

### Java (`java`)

Eclipse Temurin JDK 21 with Maven and Gradle

| Property      | Value                                                                  |
| ------------- | ---------------------------------------------------------------------- |
| **Category**  | language                                                               |
| **Conflicts** | `mysql`, `redpanda`, `mongodb`, `otel-demo-nodejs`, `otel-demo-python` |
| **Tags**      | `language`, `java`, `maven`, `gradle`                                  |
| **Ports**     | 8080, 8081                                                             |

### Jupyter (`jupyter`)

Jupyter notebook server for interactive computing and data science

| Property     | Value                                                       |
| ------------ | ----------------------------------------------------------- |
| **Category** | language                                                    |
| **Supports** | compose                                                     |
| **Requires** | `python`                                                    |
| **Tags**     | `language`, `jupyter`, `python`, `notebook`, `data-science` |
| **Ports**    | 8888                                                        |

### Node.js (`nodejs`)

Node.js LTS with TypeScript and tooling

| Property      | Value                                                            |
| ------------- | ---------------------------------------------------------------- |
| **Category**  | language                                                         |
| **Conflicts** | `grafana`, `open-webui`, `mysql`, `redpanda`, `otel-demo-nodejs` |
| **Tags**      | `language`, `nodejs`, `javascript`, `typescript`                 |

### PowerShell (`powershell`)

PowerShell Core for cross-platform scripting and automation

| Property     | Value                                 |
| ------------ | ------------------------------------- |
| **Category** | language                              |
| **Tags**     | `language`, `powershell`, `scripting` |

### Python (`python`)

Python 3.12 with linting and formatting

| Property     | Value                |
| ------------ | -------------------- |
| **Category** | language             |
| **Tags**     | `language`, `python` |

### Rust (`rust`)

Rust stable with cargo, rustfmt, and clippy

| Property      | Value                       |
| ------------- | --------------------------- |
| **Category**  | language                    |
| **Conflicts** | `grafana`, `open-webui`     |
| **Tags**      | `language`, `rust`, `cargo` |
| **Ports**     | 8080, 3000                  |

## Database Overlays

### Apache Jena Fuseki (`fuseki`)

SPARQL 1.1 server and triplestore backed by Apache Jena TDB

| Property       | Value                                                                             |
| -------------- | --------------------------------------------------------------------------------- |
| **Category**   | database                                                                          |
| **Supports**   | compose                                                                           |
| **Suggests**   | `java`, `python`, `nodejs`                                                        |
| **Tags**       | `database`, `rdf`, `sparql`, `triplestore`, `semantic-web`, `linked-data`, `jena` |
| **Repeatable** | yes                                                                               |
| **Ports**      | 3030/http                                                                         |

### DuckDB (`duckdb`)

In-process analytical database for OLAP workloads

| Property     | Value                                            |
| ------------ | ------------------------------------------------ |
| **Category** | database                                         |
| **Suggests** | `python`, `jupyter`                              |
| **Tags**     | `database`, `analytics`, `sql`, `duckdb`, `olap` |

### MinIO (`minio`)

S3-compatible object storage with web console

| Property      | Value                                                  |
| ------------- | ------------------------------------------------------ |
| **Category**  | database                                               |
| **Supports**  | compose                                                |
| **Suggests**  | `prometheus`, `grafana`                                |
| **Conflicts** | `localstack`                                           |
| **Tags**      | `database`, `storage`, `s3`, `object-storage`, `minio` |
| **Ports**     | 9000, 9001                                             |

### MongoDB (`mongodb`)

MongoDB 8 with Mongo Express web UI

| Property      | Value                                        |
| ------------- | -------------------------------------------- |
| **Category**  | database                                     |
| **Supports**  | compose                                      |
| **Suggests**  | `prometheus`, `grafana`                      |
| **Conflicts** | `redpanda`, `otel-demo-python`, `go`, `java` |
| **Tags**      | `database`, `nosql`, `mongodb`, `document`   |
| **Ports**     | 27017/tcp, 8081/http                         |

### MySQL (`mysql`)

MySQL 8 with phpMyAdmin web UI

| Property      | Value                                                                   |
| ------------- | ----------------------------------------------------------------------- |
| **Category**  | database                                                                |
| **Supports**  | compose                                                                 |
| **Suggests**  | `prometheus`, `grafana`                                                 |
| **Conflicts** | `redpanda`, `nodejs`, `bun`, `go`, `java`, `dotnet`, `otel-demo-nodejs` |
| **Tags**      | `database`, `sql`, `mysql`                                              |
| **Ports**     | 3306/tcp, 8080/http                                                     |

### pgvector (PostgreSQL + vector) (`pgvector`)

PostgreSQL 16 with the pgvector extension for vector similarity search

| Property      | Value                                                             |
| ------------- | ----------------------------------------------------------------- |
| **Category**  | database                                                          |
| **Supports**  | compose                                                           |
| **Suggests**  | `ollama`, `python`, `nodejs`, `prometheus`, `grafana`             |
| **Conflicts** | `postgres`                                                        |
| **Tags**      | `database`, `sql`, `vector`, `embeddings`, `postgres`, `pgvector` |
| **Ports**     | 5432/tcp                                                          |

### PostgreSQL (`postgres`)

PostgreSQL 16 database

| Property       | Value                         |
| -------------- | ----------------------------- |
| **Category**   | database                      |
| **Supports**   | compose                       |
| **Suggests**   | `prometheus`, `grafana`       |
| **Conflicts**  | `pgvector`                    |
| **Tags**       | `database`, `sql`, `postgres` |
| **Repeatable** | yes                           |
| **Ports**      | 5432/tcp                      |

### Qdrant (`qdrant`)

High-performance vector database for similarity search and embeddings

| Property     | Value                                                                   |
| ------------ | ----------------------------------------------------------------------- |
| **Category** | database                                                                |
| **Supports** | compose                                                                 |
| **Suggests** | `ollama`, `python`, `nodejs`, `prometheus`, `grafana`, `otel-collector` |
| **Tags**     | `database`, `vector`, `embeddings`, `search`, `qdrant`                  |
| **Ports**    | 6333/http, 6334/grpc                                                    |

### Redis (`redis`)

Redis 7 cache

| Property       | Value                        |
| -------------- | ---------------------------- |
| **Category**   | database                     |
| **Supports**   | compose                      |
| **Suggests**   | `prometheus`, `grafana`      |
| **Tags**       | `database`, `cache`, `redis` |
| **Repeatable** | yes                          |
| **Ports**      | 6379/tcp                     |

### SQL Server (`sqlserver`)

SQL Server 2022 for Linux

| Property       | Value                                       |
| -------------- | ------------------------------------------- |
| **Category**   | database                                    |
| **Supports**   | compose                                     |
| **Suggests**   | `dotnet`, `prometheus`, `grafana`           |
| **Tags**       | `database`, `sql`, `sqlserver`, `microsoft` |
| **Repeatable** | yes                                         |
| **Ports**      | 1433                                        |

### SQLite (`sqlite`)

SQLite with litecli and VS Code extensions

| Property     | Value                                   |
| ------------ | --------------------------------------- |
| **Category** | database                                |
| **Suggests** | `python`                                |
| **Tags**     | `database`, `sql`, `sqlite`, `embedded` |

## Observability Overlays

### Jaeger (`jaeger`)

Distributed tracing backend

| Property      | Value                                |
| ------------- | ------------------------------------ |
| **Category**  | observability                        |
| **Supports**  | compose                              |
| **Conflicts** | `tempo`                              |
| **Tags**      | `observability`, `tracing`, `jaeger` |
| **Ports**     | 16686/http                           |

### Loki (`loki`)

Log aggregation system

| Property     | Value                           |
| ------------ | ------------------------------- |
| **Category** | observability                   |
| **Supports** | compose                         |
| **Suggests** | `promtail`                      |
| **Tags**     | `observability`, `logs`, `loki` |
| **Ports**    | 3100/http                       |

### Prometheus (`prometheus`)

Metrics collection and monitoring

| Property     | Value                                    |
| ------------ | ---------------------------------------- |
| **Category** | observability                            |
| **Supports** | compose                                  |
| **Suggests** | `alertmanager`                           |
| **Tags**     | `observability`, `metrics`, `prometheus` |
| **Ports**    | 9090/http                                |

### Tempo (`tempo`)

Lightweight distributed tracing backend (alternative to Jaeger)

| Property      | Value                                          |
| ------------- | ---------------------------------------------- |
| **Category**  | observability                                  |
| **Supports**  | compose                                        |
| **Suggests**  | `otel-collector`, `grafana`                    |
| **Conflicts** | `jaeger`                                       |
| **Tags**      | `observability`, `tracing`, `tempo`, `grafana` |
| **Ports**     | 3200                                           |

### Alertmanager (`alertmanager`)

Alert routing and notification management for Prometheus

| Property     | Value                                   |
| ------------ | --------------------------------------- |
| **Category** | observability                           |
| **Supports** | compose                                 |
| **Requires** | `prometheus`                            |
| **Tags**     | `observability`, `alerts`, `prometheus` |
| **Ports**    | 9093                                    |

### OpenTelemetry Collector (`otel-collector`)

Telemetry collection pipeline

| Property     | Value                                         |
| ------------ | --------------------------------------------- |
| **Category** | observability                                 |
| **Supports** | compose                                       |
| **Suggests** | `jaeger`, `prometheus`                        |
| **Tags**     | `observability`, `telemetry`, `opentelemetry` |
| **Ports**    | 4317, 4318, 8888, 8889                        |

### Promtail (`promtail`)

Log shipping agent for Loki with Docker auto-discovery

| Property     | Value                                       |
| ------------ | ------------------------------------------- |
| **Category** | observability                               |
| **Supports** | compose                                     |
| **Requires** | `loki`                                      |
| **Tags**     | `observability`, `logs`, `promtail`, `loki` |

### Grafana (`grafana`)

Observability visualization dashboard with auto-provisioning

| Property      | Value                                  |
| ------------- | -------------------------------------- |
| **Category**  | observability                          |
| **Supports**  | compose                                |
| **Requires**  | `prometheus`                           |
| **Suggests**  | `loki`, `jaeger`, `tempo`, `promtail`  |
| **Conflicts** | `open-webui`, `nodejs`, `bun`, `rust`  |
| **Tags**      | `observability`, `ui`, `visualization` |
| **Ports**     | 3000/http                              |

### OTel Demo (Node.js) (`otel-demo-nodejs`)

Sample Node.js app with OpenTelemetry instrumentation

| Property      | Value                                                        |
| ------------- | ------------------------------------------------------------ |
| **Category**  | observability                                                |
| **Supports**  | compose                                                      |
| **Requires**  | `otel-collector`                                             |
| **Suggests**  | `jaeger`, `tempo`, `prometheus`, `loki`, `grafana`           |
| **Conflicts** | `mysql`, `redpanda`, `nodejs`, `bun`, `go`, `java`, `dotnet` |
| **Tags**      | `observability`, `demo`, `nodejs`, `opentelemetry`           |
| **Ports**     | 8080                                                         |

### OTel Demo (Python) (`otel-demo-python`)

Sample Python Flask app with OpenTelemetry instrumentation

| Property      | Value                                              |
| ------------- | -------------------------------------------------- |
| **Category**  | observability                                      |
| **Supports**  | compose                                            |
| **Requires**  | `otel-collector`                                   |
| **Suggests**  | `jaeger`, `tempo`, `prometheus`, `loki`, `grafana` |
| **Conflicts** | `mongodb`, `redpanda`, `go`, `java`                |
| **Tags**      | `observability`, `demo`, `python`, `opentelemetry` |
| **Ports**     | 8081                                               |

## Cloud Tool Overlays

### Ansible (`ansible`)

Automation and configuration management with Ansible and ansible-lint

| Property     | Value                                         |
| ------------ | --------------------------------------------- |
| **Category** | cloud                                         |
| **Suggests** | `aws-cli`, `azure-cli`, `gcloud`, `terraform` |
| **Tags**     | `cloud`, `iac`, `automation`, `ansible`       |

### Argo CD CLI (`argocd`)

GitOps CLI for managing Argo CD applications and sync workflows

| Property     | Value                                     |
| ------------ | ----------------------------------------- |
| **Category** | cloud                                     |
| **Suggests** | `kubectl-helm`, `k3d`, `kind`             |
| **Tags**     | `cloud`, `kubernetes`, `gitops`, `argocd` |

### AWS CLI (`aws-cli`)

Amazon Web Services command-line tools

| Property     | Value                 |
| ------------ | --------------------- |
| **Category** | cloud                 |
| **Tags**     | `cloud`, `aws`, `cli` |

### Azure CLI (`azure-cli`)

Microsoft Azure command-line tools

| Property     | Value                   |
| ------------ | ----------------------- |
| **Category** | cloud                   |
| **Tags**     | `cloud`, `azure`, `cli` |

### Google Cloud SDK (`gcloud`)

Google Cloud Platform command-line tools (gcloud, gsutil, bq)

| Property     | Value                           |
| ------------ | ------------------------------- |
| **Category** | cloud                           |
| **Tags**     | `cloud`, `gcp`, `google`, `cli` |

### k3d (`k3d`)

Lightweight local Kubernetes clusters using k3s in Docker

| Property      | Value                                                 |
| ------------- | ----------------------------------------------------- |
| **Category**  | cloud                                                 |
| **Requires**  | `docker-in-docker`                                    |
| **Suggests**  | `kubectl-helm`                                        |
| **Conflicts** | `kind`                                                |
| **Tags**      | `cloud`, `kubernetes`, `k8s`, `k3d`, `k3s`, `testing` |

### kind (Kubernetes in Docker) (`kind`)

Local Kubernetes cluster for development and testing

| Property      | Value                                           |
| ------------- | ----------------------------------------------- |
| **Category**  | cloud                                           |
| **Requires**  | `docker-in-docker`                              |
| **Suggests**  | `kubectl-helm`                                  |
| **Conflicts** | `k3d`                                           |
| **Tags**      | `cloud`, `kubernetes`, `k8s`, `kind`, `testing` |

### kubectl + Helm (`kubectl-helm`)

Kubernetes CLI and Helm package manager

| Property     | Value                         |
| ------------ | ----------------------------- |
| **Category** | cloud                         |
| **Tags**     | `cloud`, `kubernetes`, `helm` |

### LocalStack (`localstack`)

Local AWS cloud stack for development and testing

| Property      | Value                                   |
| ------------- | --------------------------------------- |
| **Category**  | cloud                                   |
| **Supports**  | compose                                 |
| **Suggests**  | `aws-cli`                               |
| **Conflicts** | `minio`                                 |
| **Tags**      | `cloud`, `aws`, `testing`, `localstack` |
| **Ports**     | 4566, 4571                              |

### Pulumi (`pulumi`)

Modern Infrastructure as Code with TypeScript/Python/Go

| Property     | Value                                      |
| ------------ | ------------------------------------------ |
| **Category** | cloud                                      |
| **Tags**     | `cloud`, `iac`, `pulumi`, `infrastructure` |

### Terraform (`terraform`)

Infrastructure as Code with HCL (includes tflint)

| Property     | Value                                         |
| ------------ | --------------------------------------------- |
| **Category** | cloud                                         |
| **Tags**     | `cloud`, `iac`, `terraform`, `infrastructure` |

## Dev Tool Overlays

### Spec Kit (SDD) (`spec-kit`)

Specify CLI for Spec-Driven Development with any AI coding agent

| Property     | Value                                                    |
| ------------ | -------------------------------------------------------- |
| **Category** | dev                                                      |
| **Suggests** | `python`, `codex`                                        |
| **Tags**     | `dev`, `ai`, `sdd`, `spec-driven`, `specify`, `spec-kit` |

### Pandoc PDF (`pandoc`)

Pandoc with XeLaTeX, Mermaid diagrams, and quality fonts for Markdown-to-PDF export

| Property     | Value                                                          |
| ------------ | -------------------------------------------------------------- |
| **Category** | dev                                                            |
| **Suggests** | `nodejs`                                                       |
| **Tags**     | `dev`, `pandoc`, `pdf`, `latex`, `markdown`, `docs`, `mermaid` |

### Amp (`amp`)

Sourcegraph Amp CLI for AI-powered code generation and assistance

| Property     | Value                             |
| ------------ | --------------------------------- |
| **Category** | dev                               |
| **Requires** | `nodejs`                          |
| **Tags**     | `dev`, `ai`, `amp`, `sourcegraph` |

### Claude Code (`claude-code`)

Anthropic Claude Code CLI for AI-powered development assistance

| Property     | Value                              |
| ------------ | ---------------------------------- |
| **Category** | dev                                |
| **Requires** | `nodejs`                           |
| **Tags**     | `dev`, `ai`, `claude`, `anthropic` |

### Cloudflared (`cloudflared`)

Cloudflare Tunnel for securely exposing local services to the internet

| Property      | Value                                     |
| ------------- | ----------------------------------------- |
| **Category**  | dev                                       |
| **Conflicts** | `ngrok`                                   |
| **Tags**      | `dev`, `tunneling`, `proxy`, `cloudflare` |

### Codex (`codex`)

OpenAI Codex CLI for AI-powered code generation and assistance

| Property     | Value                          |
| ------------ | ------------------------------ |
| **Category** | dev                            |
| **Requires** | `nodejs`                       |
| **Tags**     | `dev`, `ai`, `code-generation` |

### ComfyUI (`comfyui`)

Node-based image/video generation UI for Stable Diffusion and generative AI workflows

| Property     | Value                                                          |
| ------------ | -------------------------------------------------------------- |
| **Category** | dev                                                            |
| **Supports** | compose                                                        |
| **Suggests** | `cuda`, `rocm`, `python`, `ollama`                             |
| **Tags**     | `dev`, `ai`, `image-generation`, `stable-diffusion`, `comfyui` |
| **Ports**    | 8188                                                           |

### Commitlint (`commitlint`)

Conventional commits validation for automated releases

| Property     | Value                                       |
| ------------ | ------------------------------------------- |
| **Category** | dev                                         |
| **Requires** | `nodejs`                                    |
| **Suggests** | `pre-commit`                                |
| **Tags**     | `dev`, `git`, `commits`, `semantic-release` |

### CUDA (NVIDIA GPU) (`cuda`)

NVIDIA CUDA libraries and GPU passthrough for containerized ML/inference workloads

| Property      | Value                                             |
| ------------- | ------------------------------------------------- |
| **Category**  | dev                                               |
| **Conflicts** | `rocm`                                            |
| **Tags**      | `dev`, `gpu`, `cuda`, `nvidia`, `ml`, `inference` |

### Dev Container CLI (`devcontainer-cli`)

Official devcontainer CLI for building and testing devcontainer configurations

| Property     | Value                                   |
| ------------ | --------------------------------------- |
| **Category** | dev                                     |
| **Suggests** | `docker-sock`, `docker-in-docker`       |
| **Tags**     | `dev`, `devcontainer`, `cli`, `testing` |

### direnv (`direnv`)

Per-directory environment variable management

| Property     | Value                              |
| ------------ | ---------------------------------- |
| **Category** | dev                                |
| **Tags**     | `dev`, `environment`, `automation` |

### Docker (host socket) (`docker-sock`)

Access host Docker daemon via socket mount (fast, local-only)

| Property      | Value              |
| ------------- | ------------------ |
| **Category**  | dev                |
| **Conflicts** | `docker-in-docker` |
| **Tags**      | `dev`, `docker`    |

### Docker-in-Docker (`docker-in-docker`)

Isolated Docker daemon inside container (portable, works in Codespaces)

| Property      | Value           |
| ------------- | --------------- |
| **Category**  | dev             |
| **Conflicts** | `docker-sock`   |
| **Tags**      | `dev`, `docker` |

### Gemini CLI (`gemini-cli`)

Google Gemini CLI for AI-powered development assistance

| Property     | Value                           |
| ------------ | ------------------------------- |
| **Category** | dev                             |
| **Requires** | `nodejs`                        |
| **Tags**     | `dev`, `ai`, `gemini`, `google` |

### Git Helpers (`git-helpers`)

Git LFS, GitHub CLI, GPG/SSH support for secure Git operations

| Property     | Value                                  |
| ------------ | -------------------------------------- |
| **Category** | dev                                    |
| **Tags**     | `dev`, `git`, `security`, `ssh`, `gpg` |

### Gitea CLI (tea) (`gitea-cli`)

Official Gitea CLI for issues, pull requests, and releases

| Property     | Value                 |
| ------------ | --------------------- |
| **Category** | dev                   |
| **Tags**     | `cli`, `git`, `gitea` |

### GitHub Copilot CLI (`copilot-cli`)

GitHub Copilot CLI for terminal-first AI coding assistance

| Property     | Value                                   |
| ------------ | --------------------------------------- |
| **Category** | dev                                     |
| **Requires** | `nodejs`                                |
| **Tags**     | `dev`, `ai`, `github`, `copilot`, `cli` |

### gRPC Tools (`grpc-tools`)

Protocol Buffers compiler, Buf, and grpcurl for gRPC development

| Property     | Value                            |
| ------------ | -------------------------------- |
| **Category** | dev                              |
| **Tags**     | `dev`, `grpc`, `protobuf`, `api` |

### HermIT Ontology Reasoner (`hermit`)

OWL 2 DL ontology reasoning CLI powered by HermIT

| Property     | Value                                                          |
| ------------ | -------------------------------------------------------------- |
| **Category** | dev                                                            |
| **Requires** | `java`                                                         |
| **Suggests** | `fuseki`                                                       |
| **Tags**     | `dev`, `ontology`, `owl`, `reasoner`, `semantic-web`, `hermit` |

### Just Task Runner (`just`)

Fast, simple command runner (Rust-based alternative to Make)

| Property     | Value                        |
| ------------ | ---------------------------- |
| **Category** | dev                          |
| **Tags**     | `dev`, `automation`, `tasks` |

### Keycloak (`keycloak`)

Open-source identity and access management (OIDC/OAuth2)

| Property     | Value                                       |
| ------------ | ------------------------------------------- |
| **Category** | dev                                         |
| **Supports** | compose                                     |
| **Requires** | `postgres`                                  |
| **Tags**     | `dev`, `auth`, `oidc`, `oauth2`, `identity` |
| **Ports**    | 8180/http                                   |

### Mailpit (`mailpit`)

Email testing tool with web UI and SMTP server

| Property     | Value                             |
| ------------ | --------------------------------- |
| **Category** | dev                               |
| **Supports** | compose                           |
| **Tags**     | `dev`, `email`, `smtp`, `testing` |
| **Ports**    | 8025/http, 1025/tcp               |

### MkDocs (`mkdocs`)

Material for MkDocs - professional documentation generator

| Property      | Value                               |
| ------------- | ----------------------------------- |
| **Category**  | dev                                 |
| **Requires**  | `python`                            |
| **Conflicts** | `mkdocs2`                           |
| **Tags**      | `documentation`, `mkdocs`, `python` |
| **Ports**     | 8000                                |

### MkDocs 2 (`mkdocs2`)

MkDocs 2.0 pre-release (encode/mkdocs) — smart, simple website design tool

| Property      | Value                                      |
| ------------- | ------------------------------------------ |
| **Category**  | dev                                        |
| **Requires**  | `python`                                   |
| **Conflicts** | `mkdocs`                                   |
| **Tags**      | `dev`, `documentation`, `mkdocs`, `python` |
| **Ports**     | 8000                                       |

### Modern CLI Tools (`modern-cli-tools`)

jq, yq, ripgrep, fd, bat - Essential modern command-line tools

| Property     | Value                        |
| ------------ | ---------------------------- |
| **Category** | dev                          |
| **Tags**     | `dev`, `cli`, `productivity` |

### ngrok (`ngrok`)

Secure tunneling for webhook testing and external access

| Property      | Value                          |
| ------------- | ------------------------------ |
| **Category**  | dev                            |
| **Conflicts** | `cloudflared`                  |
| **Tags**      | `dev`, `tunneling`, `webhooks` |
| **Ports**     | 4040                           |

### Ollama (`ollama`)

Local LLM inference server with OpenAI-compatible API

| Property     | Value                                                                    |
| ------------ | ------------------------------------------------------------------------ |
| **Category** | dev                                                                      |
| **Supports** | compose                                                                  |
| **Requires** | `ollama-cli`                                                             |
| **Suggests** | `codex`, `claude-code`, `amp`, `prometheus`, `grafana`, `otel-collector` |
| **Tags**     | `dev`, `ai`, `llm`, `inference`, `ollama`                                |
| **Ports**    | 11434                                                                    |

### Ollama CLI (`ollama-cli`)

Ollama command-line client for local or remote Ollama servers

| Property     | Value                                   |
| ------------ | --------------------------------------- |
| **Category** | dev                                     |
| **Suggests** | `ollama`, `codex`, `claude-code`, `amp` |
| **Tags**     | `dev`, `ai`, `llm`, `ollama`, `cli`     |

### Open WebUI (`open-webui`)

Browser-based chat UI for Ollama and OpenAI-compatible LLM backends

| Property      | Value                                         |
| ------------- | --------------------------------------------- |
| **Category**  | dev                                           |
| **Supports**  | compose                                       |
| **Suggests**  | `ollama`, `prometheus`, `otel-collector`      |
| **Conflicts** | `grafana`, `nodejs`, `bun`, `rust`            |
| **Tags**      | `dev`, `ai`, `llm`, `ui`, `chat`, `openwebui` |
| **Ports**     | 3000/http                                     |

### OpenAPI Tools (`openapi-tools`)

OpenAPI/Swagger tooling for API development and documentation

| Property     | Value                                               |
| ------------ | --------------------------------------------------- |
| **Category** | dev                                                 |
| **Suggests** | `nodejs`                                            |
| **Tags**     | `dev`, `openapi`, `swagger`, `api`, `documentation` |

### opencode (`opencode`)

opencode AI coding agent for terminal-based development assistance

| Property     | Value                   |
| ------------ | ----------------------- |
| **Category** | dev                     |
| **Requires** | `nodejs`                |
| **Tags**     | `dev`, `ai`, `opencode` |

### Pi (`pi`)

Minimal terminal coding agent with multi-provider LLM support

| Property     | Value                              |
| ------------ | ---------------------------------- |
| **Category** | dev                                |
| **Requires** | `nodejs`                           |
| **Tags**     | `dev`, `ai`, `coding-agent`, `llm` |

### Playwright (`playwright`)

Browser automation and testing framework

| Property     | Value                       |
| ------------ | --------------------------- |
| **Category** | dev                         |
| **Requires** | `nodejs`                    |
| **Tags**     | `dev`, `testing`, `browser` |

### Pre-commit Framework (`pre-commit`)

Automated code quality gates with pre-commit hooks

| Property     | Value                            |
| ------------ | -------------------------------- |
| **Category** | dev                              |
| **Requires** | `python`                         |
| **Suggests** | `commitlint`                     |
| **Tags**     | `dev`, `git`, `quality`, `hooks` |

### ROCm (AMD GPU) (`rocm`)

AMD ROCm libraries and GPU passthrough for containerized ML/inference workloads

| Property      | Value                                          |
| ------------- | ---------------------------------------------- |
| **Category**  | dev                                            |
| **Suggests**  | `comfyui`                                      |
| **Conflicts** | `cuda`                                         |
| **Tags**      | `dev`, `gpu`, `rocm`, `amd`, `ml`, `inference` |

### Skaffold (`skaffold`)

Continuous development and deployment pipeline for Kubernetes applications

| Property      | Value                                                        |
| ------------- | ------------------------------------------------------------ |
| **Category**  | dev                                                          |
| **Suggests**  | `kubectl-helm`, `kind`, `k3d`                                |
| **Conflicts** | `tilt`                                                       |
| **Tags**      | `dev`, `kubernetes`, `k8s`, `cicd`, `deployment`, `skaffold` |

### Taskfile (task) (`task`)

Modern task runner and build tool using Taskfiles

| Property     | Value                                    |
| ------------ | ---------------------------------------- |
| **Category** | dev                                      |
| **Suggests** | `modern-cli-tools`, `kubectl-helm`       |
| **Tags**     | `dev`, `automation`, `taskfile`, `build` |

### Tilt (`tilt`)

Live update and orchestration for Kubernetes development

| Property      | Value                                                    |
| ------------- | -------------------------------------------------------- |
| **Category**  | dev                                                      |
| **Suggests**  | `kind`, `kubectl-helm`                                   |
| **Conflicts** | `skaffold`                                               |
| **Tags**      | `dev`, `kubernetes`, `k8s`, `development`, `live-reload` |
| **Ports**     | 10350                                                    |

### Windsurf CLI (`windsurf-cli`)

Codeium Windsurf CLI for AI-powered development assistance

| Property     | Value                              |
| ------------ | ---------------------------------- |
| **Category** | dev                                |
| **Requires** | `nodejs`                           |
| **Tags**     | `dev`, `ai`, `windsurf`, `codeium` |

## Dependency Model

### Dependency Types

- **Requires**: Hard dependencies that must be present. The composer will automatically add these.
- **Suggests**: Soft dependencies that work well together. Users may be prompted to add these.
- **Conflicts**: Mutually exclusive overlays. Cannot be used together.

### Auto-Resolution

When you select an overlay with required dependencies, the composer automatically includes them.
For example, selecting `grafana` will automatically include `prometheus`.

### Port Declarations

Each overlay declares its ports explicitly. When using port offset, all declared ports are shifted by the same offset.

---
