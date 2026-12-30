FROM nginx:stable-alpine
ENV PORT=10000
RUN mkdir -p /etc/nginx/templates && printf 'server { listen ${PORT}; server_name _; root /usr/share/nginx/html; index index.html; }\n' > /etc/nginx/templates/default.conf.template
COPY baday.html /usr/share/nginx/html/index.html
EXPOSE 10000
