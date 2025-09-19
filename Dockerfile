FROM alpine:3.20

ARG PB_VERSION=0.30.0
RUN adduser -D -H -s /sbin/nologin pocketbase \
 && apk add --no-cache ca-certificates curl unzip tzdata

WORKDIR /pb
RUN curl -L -o pb.zip https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip \
 && unzip pb.zip && rm pb.zip && chmod +x /pb/pocketbase \
 && mkdir -p /pb/pb_data /pb/pb_public /pb/pb_hooks

EXPOSE 8080
ENV TZ=Europe/Paris
CMD ["/pb/pocketbase","serve","--http=0.0.0.0:8080","--encryptionEnv=PB_ENCRYPTION_KEY","--origins=*"]
