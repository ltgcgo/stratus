FROM localhost/stratus-deno:latest

ARG TARGETARCH

WORKDIR /data

COPY ./includes-${TARGETARCH} /data/
RUN sh /data/install.sh

#CMD ["sh", "run.sh"]
#CMD ["sleep", "infinite"]
CMD ["/sbin/init"]
