>NOTE: Here are key commands used in this task
```bash
    # To create an alias in wsl
    alias db="docker exec -it <container name> psql -U <username> -d <database name>

    # To run schema in the schema.sql file
    docker exec -i <database name> psql -U <username> -d <database name> < schema.sql

    # To seed the database
    docker exec -i <database name> psql -U <username> -d <database name> < seed.sql

    # To see the execution time taken to run a simple search query
    db -c "explain analyze select * from bookings where user_id=5000"

    # To optimize the database, create an index and repeat the explain analyze again then check the execution time
    db -c "create index index_bookings_userId on bookings(user_id)"

    # To see list of tables (NB: db is an alias)
    db -c "\dt"

    # To partition, a seperate table has to be created and should be named accordingly
    db -c"
    > create table bookings_partitioned(id SERIAL,
    user_id INT,
    property_id INT,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP) PARTITION BY RANGE (created_at);"

    # The partitioned table can further be partitioned according to dates
    db -c "CREATE TABLE bookings_2022 PARTITION OF bookings_partitioned FOR VALUES FROM ('2022-01-01') TO ('2023-01-01');"
    db -c "CREATE TABLE bookings_2023 PARTITION OF bookings_partitioned FOR VALUES FROM ('2023-01-01') TO ('2024-01-01');"

    # To insert everything in bookings into booking_partitioned table, we do:
    db -c "INSERT INTO bookings_partitioned select * from bookings"
```