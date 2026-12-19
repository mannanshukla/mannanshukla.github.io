# Mannan Shukla

Sunnyvale, CA · U.S. Citizen · [mannan.dev](https://mannan.dev/)

[(609) 575-0436](tel:+16095750436) · [mannanshukla@icloud.com](mailto:mannanshukla@icloud.com) · [linkedin.com/in/mannanshukla](https://linkedin.com/in/mannanshukla) · [github.com/mannanshukla](https://github.com/mannanshukla)

## Experience

### Founder & Engineer [Jul 2026 - Present]{.date}

**spawnpoint** · San Francisco, CA · [getspawnpoint.com](https://getspawnpoint.com)

Built a hosting platform that lets developers deploy apps from Claude Code or Codex and share private links.

- Wrote a Go MCP server with 41 tools so coding agents can deploy apps and provision databases.
- Built a 35-task eval suite to tune prompts, cutting Qwen 3.5 4B file input errors from 13 to 4 in 7 paired runs.
- Isolated each app backend on its own EC2 virtual machine and served static sites directly from S3.
- Cut median deploy time for a 4 MB app from [93 to 72 seconds](https://getspawnpoint.com/blog/the-machine-makes-the-first-move/) by having each VM fetch a single archive.
- Added automatic rollback that restored our [Discord sales bot](https://getspawnpoint.com/blog/building-a-treg-powered-crm/) in under a minute after a failed update.
- Secured private links with Auth0 email codes for viewers and app-scoped OAuth 2.1 tokens for MCP clients.
- Built a metered inference gateway that serves open models through the OpenAI and Anthropic SDKs.

### Software Engineer [Jul 2025 - Jul 2026]{.date}

**Voltage Park / Lightning AI** · San Francisco, CA and Redmond, WA

- Cut vLLM rollouts from 10-30 minutes to seconds with a Go sidecar that hot-reloads model weights.
- Wrote Kubernetes controllers in Go to recover GPU inference replicas by replaying DynamoDB events.
- Managed a multi-tenant GPU platform with Argo CD, Helm, Cilium, Envoy and NVIDIA GPU Operator.
- Automated Slurm node drains, RMA tickets and Slack alerts for ECC, PCIe, thermal and NCCL faults.
- Resolved scheduling, networking and distributed training incidents on production H100 clusters.
- Balanced S3 traffic across VAST nodes with health-aware P2C routing, lock-free counters and failover.
- Released vp-cloud-sdk, a Python SDK for fleet, node and remediation APIs, through GitHub Actions.

## Projects

### Qwen2.5-0.5B Inference Engine

- Designed a PyTorch runtime for an RTX 4090 with KV caching, continuous batching and chunked prefill.
- Built a test workload to measure stalls across four streams when a 2,048-token prompt arrives.

## Technical Skills

**Languages** Go, Python, TypeScript, Bash\
**ML & agents** PyTorch, Hugging Face, LoRA, LangGraph, Kubeflow, Model Context Protocol (MCP)\
**Inference** vLLM, SGLang, TensorRT, NVIDIA Dynamo, PagedAttention, KV caching, continuous batching\
**Infrastructure** AWS, PostgreSQL, Kubernetes, Docker, Helm, Terraform, Cilium, Slurm, CUDA, NCCL, DCGM\
**Operations** Argo CD, GitOps, CI/CD, GitHub Actions, Prometheus, Grafana, Caddy, Auth0, Stripe

## Education

### Rutgers University - New Brunswick [May 2025]{.date}

Bachelor of Science in Computer Science, cum laude · President, Student Linux User Group (RUSLUG)
