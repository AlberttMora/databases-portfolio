# Databases Portfolio

SQL lab projects for the Databases course. Airport management system with complex schema design and advanced queries.

## Lab 2 — Schema Design

Airport database DDL with ISA hierarchy (persons → owners, employees, pilots), many-to-many relationships, and foreign keys with CASCADE/RESTRICT differentiated by business logic.

**Tables:** tipo, avion, hangar, almacena, personas, propietarios, empleados, pilotos, pilotea, posee, trabaja

## Lab 3 — Advanced Queries

10 queries of increasing complexity over the Lab 2 schema:

- Multi-table JOINs
- GROUP BY with HAVING
- LEFT JOIN for optional relationships
- Correlated subqueries
- LIMIT for top-N results
- MAX correlated subquery without ROW_NUMBER()

## Author

Albertt Mora