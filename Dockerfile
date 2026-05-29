# Dockerfile — insurance-web
#
# nginx serves the static frontend and proxies /api/* to the backend.
# API_HOST is injected at runtime via envsubst so the same image works
# in both Docker Compose (API_HOST=insurance-api) and K8s (API_HOST=insurance-api-svc).

FROM nginx:1.25-alpine

RUN rm -rf /usr/share/nginx/html/*

COPY public/ /usr/share/nginx/html/

# Place config as a template — nginx entrypoint runs envsubst on *.template files
# automatically, writing the result to /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/templates/default.conf.template

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
