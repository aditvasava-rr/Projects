#!/bin/bash
set -e

# Start SQL Server in background
/opt/mssql/bin/sqlservr &

# Wait until SQL Server is ready
echo "Waiting for SQL Server to start..."
sleep 30s

# -------------------------------------------------
# Check if database exists
# -------------------------------------------------
DB_EXISTS=$(
  /opt/mssql-tools/bin/sqlcmd \
    -S localhost -U SA -P 'YourPassword123' \
    -Q "IF DB_ID('MYDB') IS NOT NULL PRINT 'YES' ELSE PRINT 'NO'" \
    -h -1 | tr -d '\r'
)

if [ "$DB_EXISTS" = "NO" ]; then
  echo "Creating database and schema..."
  /opt/mssql-tools/bin/sqlcmd -S localhost -U SA -P 'YourPassword123' -i /tmp/schema.sql
else
  echo "Database already exists."
fi

# -------------------------------------------------
# Seed data only if tables are empty
# -------------------------------------------------
TABLE_COUNT=$(
  /opt/mssql-tools/bin/sqlcmd \
    -S localhost -U SA -P 'YourPassword123' \
    -d MYDB \
    -Q "SET NOCOUNT ON; SELECT COUNT(*) FROM dbo.cars;" \
    -h -1 -W | tr -d '\r'
)


if [ "$TABLE_COUNT" = "0" ]; then
  echo "Seeding database with test data..."
  /opt/mssql-tools/bin/sqlcmd -S localhost -U SA -P 'YourPassword123' -i /tmp/seed.sql
else
  echo "Data already present. Skipping seed."
fi

echo "Database initialization complete."
echo "All Database operations are done, the server is yours!"

# Keep container running
wait
