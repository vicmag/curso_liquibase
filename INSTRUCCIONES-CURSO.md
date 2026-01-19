#
psql -h localhost -U liquibase_user -d liquibase_demo -c "\dt"

psql -h localhost -U liquibase_user -d liquibase_demo -c "\d users"

psql -h localhost -U liquibase_user -d liquibase_demo -c "SELECT * FROM users;"

psql -h localhost -U liquibase_user -d liquibase_demo -c "SELECT id, author, filename FROM databasechangelog;"

#Tag
liquibase --url="jdbc:postgresql://localhost:5432/liquibase_demo" --username=liquibase_user --password=liquibase_pass --changelog-file=changelog_master.json tag ANTES_PHONE_COLUMN

# Esto ejecutará el rollback definido (DROP COLUMN phone_number)
liquibase --url="jdbc:postgresql://localhost:5432/liquibase_demo" --username=liquibase_user --password=liquibase_pass --changelog-file=changelog_master.json rollback ANTES_PHONE_COLUMN

#Otro tipo de rollback
liquibase --url="jdbc:postgresql://localhost:5432/liquibase_demo" --username=liquibase_user --password=liquibase_pass --changelog-file=changelog_master.json rollback-count 1

#MaxID
psql -h localhost -U liquibase_user -d liquibase_demo -c "
SELECT 
  MAX(SPLIT_PART(SPLIT_PART(id, ':', 3), '-', 1)::INT) as max_id_numero
FROM databasechangelog 
WHERE exectype != 'TAG' 
  AND SPLIT_PART(id, ':', 3) LIKE '%-%';
"