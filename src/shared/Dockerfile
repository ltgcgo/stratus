#FROM docker.io/alpine:latest
FROM docker.io/frolvlad/alpine-glibc:latest

WORKDIR /data

COPY ./includes /data/
RUN sh /data/install.sh

EXPOSE 8000
CMD ["sh", "run.sh"]
#CMD ["sleep", "infinite"]
