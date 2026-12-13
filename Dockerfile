FROM alpine:3.17.6

COPY disk-report.sh /app/disk-report.sh
RUN chmod +x /app/disk-report.sh

CMD ["/app/disk-report.sh"]
