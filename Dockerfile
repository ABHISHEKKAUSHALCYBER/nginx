FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends nginx \
    && rm -rf /var/lib/apt/lists/*

COPY myweb/ /var/www/html/

COPY nginx.sh /nginx.sh

RUN chmod +x /nginx.sh

EXPOSE 80

CMD ["/nginx.sh"]
