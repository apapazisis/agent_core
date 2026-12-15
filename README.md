# AWS AgentCore

### The repository of the course
Repository: https://github.com/awswithchetan/aws-ai-agentcore.git

### Build and Push image to ECR

1. docker build --provenance=false --platform linux/arm64 -t aria-agent .
2. docker tag aria-agent:latest 935478558711.dkr.ecr.eu-central-1.amazonaws.com/aria-agent:latest
3. docker push 935478558711.dkr.ecr.eu-central-1.amazonaws.com/aria-agent:latest