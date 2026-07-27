FROM debian:bookworm

RUN apt-get update && apt-get install -y vsftpd

COPY tools/ftp.sh /usr/local/bin/ftp.sh

RUN chmod +x /usr/local/bin/ftp.sh

ENTRYPOINT [ "/usr/local/bin/ftp.sh" ]
