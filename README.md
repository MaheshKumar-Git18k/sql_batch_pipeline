A lightweight, containerized database execution engine built on Docker and MySQL 8.0. This 
project establishes an automated, reproducible container environment to execute a 35-query 
SQL batch against a remote MySQL instance. By decoupling environment configura on from 
source code, the pipeline guarantees cross-pla orm execu on consistency while strictly 
adhering to security and secret-management best practices.

docker run --rm --env-file .env maheshkumar18k/prce-001 

Runtime Phase: Docker spins up the container using `docker run --rm --env-file .env`. 
Environment variables (`DB_HOST`, `DB_USER`, `MYSQL_PWD`, `DB_NAME`) are injected into 
the container's shell session at runme. 

Query Execu on Phase: The container's default shell command (`sh -c`) invokes the native 
`mysql` CLI tool and sources `/app/project_query.sql` sequen ally. Upon completion, the 
container automa cally terminates and cleans up (`--rm`) 


