# Dockerfile para simular a instância EC2 que será criada 

FROM ubuntu:24.04

COPY web.sh /usr/local/bin/web.sh

RUN chmod 0755 /usr/local/bin/web.sh
RUN /usr/local/bin/web.sh setup

EXPOSE 80

CMD ["/usr/local/bin/web.sh", "start"]
