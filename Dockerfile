FROM nginxinc/nginx-unprivileged:1.27-alpine

# Port the server listens on (serverless platforms usually inject PORT)
ENV PORT=8080
# Gophers API URL, can be overridden at runtime (docker run -e API_URL=...)
ENV API_URL=https://gophers-api-5qaj8.eu-west-par.serverless.ovh.net/gophers

# nginx config template: ${PORT} and ${API_URL} are substituted at container startup
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8080
