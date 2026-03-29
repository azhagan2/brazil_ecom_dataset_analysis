

In this project, I've learned and implemented dbt-core fundamental concepts such as following : 

1. ADLC - Analytics Development Life cycle, which includes, Plan, Develop, Test, Deploy, Operate, Observe, Discover, Analyze

2. Sources, Models (Stage, Intermediate, Marts)




Important commands used in this projects are, 

1. `dbt deps` - used to install packages 
2. `dbt run-operation generate_source --args '{"schema_name": "jaffle_shop", "database_name": "raw"}'` - used to generate sources yml files using codegen package
3. `dbt source freshness` - used to check the source freshness, not exceeding time, mentioned in the sources yml file (this will not comes under test. source freshness has to run separately )
4. `rmdir /s /q dbt_packages` - remove existing packages, if error happening when installing new packages
5. `dbt debug` - to check for any errors
6. `dbt build` - to run and test the models 
7. `dbt test` - to test the models with singular and generic tests
8. `dbt run-operation generate_base_model --args '{"source_name": "jaffle_shop", "table_name": "payment"}'`
9. `dbt test -s source:jaffle_shop` - To test a specirfic object or use * for all after ':'




Tips for testing: 

1. Test your sources, when we are checking our raw data landed correctly. Always using generics tests for sources is more than enough. 
2. Test your models, to validate the transformations. From generic to singular, we can do all test.  
     
     Test sources for data integrity and test models for transformation integrity



