export db_name=$SENAITE_DB_NAME
export db_username=$SENAITE_DB_USER
export db_password=$SENAITE_DB_PASSWORD

echo "Creating '$db_username' user and '$db_name' database..."

createuser -- "$db_username"
createdb -- "$db_name"

psql -X -v ON_ERROR_STOP=1 -d "$db_name" \
    -v db_name="$db_name" -v db_username="$db_username" -v db_password="$db_password" <<'SQL'
ALTER USER :"db_username" WITH PASSWORD :'db_password';
GRANT ALL PRIVILEGES ON DATABASE :"db_name" TO :"db_username";
GRANT USAGE, CREATE ON SCHEMA public TO :"db_username";
SQL
