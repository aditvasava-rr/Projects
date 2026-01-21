FROM mcr.microsoft.com/mssql/server:2017-latest

ENV ACCEPT_EULA=Y
ENV SA_PASSWORD=YourPassword123

COPY schema.sql /tmp/schema.sql
COPY seed.sql /tmp/seed.sql
COPY init-db.sh /usr/src/app/init-db.sh

RUN chmod +x /usr/src/app/init-db.sh

EXPOSE 1433

CMD ["/usr/src/app/init-db.sh"]