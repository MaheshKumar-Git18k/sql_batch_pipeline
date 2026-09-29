From mysql:8.0

WORKDIR /app

COPY . /app

CMD ["sh","-c","mysql -h \"$DB_HOST\" -u \"$DB_USER\" \"$DB_NAME\" -e \"source /app/project_query.sql\""]