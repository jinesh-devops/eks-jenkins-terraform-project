FROM nginx:alpine

RUN rm /etc/nginx/conf.d/default.conf

COPY nginx.conf /etc/nginx/nginx.conf

COPY index.html /usr/share/nginx/html/

RUN addgroup -S appgroup && adduser -S appuser -G appgroup \
    && mkdir -p /tmp/client_temp \
    && chown -R appuser:appgroup /tmp

USER appuser

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]

