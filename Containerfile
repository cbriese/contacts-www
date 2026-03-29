FROM nginx:latest

COPY html /usr/share/nginx/html
COPY nginx/templates /etc/nginx/templates

EXPOSE 80
EXPOSE 443

CMD ["nginx", "-g", "daemon off;" ]
