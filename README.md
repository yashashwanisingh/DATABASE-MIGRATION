# DATABASE-MIGRATION

COMPANY: CodTech IT SOLUTIONS

NAME: YASHASHWANI SINGH

INTERN ID: CT06DR1311

DURATION: 6 WEEKS

MENTOR: NEELA SANTOSH

DESCRIPTION:
Summary Report (Under 500 Words)

The objective of Task 3 was to perform a database migration from MySQL to PostgreSQL and verify that all data remained consistent after the transfer. This involved creating a sample database, exporting it, converting the SQL dump to PostgreSQL syntax, importing it into a new PostgreSQL database, and finally validating data integrity.

First, I created a MySQL database named source_db using the script mysql/sample_schema.sql. This database consisted of two related tables: Departments and Employees. Departments contained department details, while Employees stored employee information along with a foreign key referencing Departments. Sample records were inserted into both tables, including one employee with a NULL department to reflect a real-world scenario.

Next, I exported the entire MySQL database using mysqldump. The script mysql/export_mysql.sh (or the direct command mysqldump -u root -p source_db > source_db_mysql_dump.sql) generated a file named source_db_mysql_dump.sql. This file represents the MySQL version of the complete schema and data.

Since MySQL dumps are not directly compatible with PostgreSQL, I manually converted the file into source_db_converted_for_pg.sql. The conversion steps included removing MySQL-specific clauses such as ENGINE=InnoDB and DEFAULT CHARSET, replacing AUTO_INCREMENT with PostgreSQL’s SERIAL, and removing backticks around table and column names. These conversion instructions are documented in conversion_guide.md.

I then created a new PostgreSQL database called target_db using the script postgres/create_db.sql. After that, I imported the converted SQL file into PostgreSQL using the script postgres/import_mysql_dump.sh, which reconstructs the schema and inserts all data.

To confirm successful migration, I used a verification script (verification/row_counts.sql) that checks row counts in both databases. Running the same query in MySQL’s source_db and PostgreSQL’s target_db produced identical results:

Departments: 4 rows

Employees: 6 rows

This proves that the schema and data were migrated accurately and no rows were lost or duplicated during the process.

In conclusion, Task 3 demonstrates the full workflow of database migration across different systems. It covers exporting data from MySQL, performing necessary SQL dialect conversions, importing into PostgreSQL, and validating data integrity. This hands-on process reflects practical knowledge of cross-database compatibility issues and ensures that migrated data remains accurate and reliable.
