# Production-grade Trivy Vulnerability Scanner Server for Railway 1-Click Deploy
FROM aquasec/trivy:0.58.2

# Persistent cache directory (mount a Railway Volume at /root/.cache)
ENV TRIVY_CACHE_DIR=/root/.cache
ENV TRIVY_DB_REPOSITORY=ghcr.io/aquasecurity/trivy-db:2,public.ecr.aws/aquasecurity/trivy-db:2
ENV TRIVY_JAVA_DB_REPOSITORY=ghcr.io/aquasecurity/trivy-java-db:1,public.ecr.aws/aquasecurity/trivy-java-db:1

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
