#FROM docker.io/alpine:latest
#FROM docker.io/frolvlad/alpine-glibc:latest
#FROM docker.io/library/debian:trixie-slim
FROM localhost/stratus-base:latest

ARG TARGETARCH

WORKDIR /data

COPY ./includes-${TARGETARCH} /data/
RUN sh /data/install.sh

EXPOSE 8000
#CMD ["sh", "run.sh"]
#CMD ["sleep", "infinite"]
CMD ["/sbin/init"]
