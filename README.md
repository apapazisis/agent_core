# AWS AgentCore

Repository: https://github.com/awswithchetan/aws-ai-agentcore.git


docker build --provenance=false --platform linux/arm64 -t aria-agent .

docker tag aria-agent:latest 935478558711.dkr.ecr.eu-central-1.amazonaws.com/aria-agent:latest

docker push 935478558711.dkr.ecr.eu-central-1.amazonaws.com/aria-agent:latest