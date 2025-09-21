-- Delete the geographical_location table.
-- DROP TABLE geographical_location;
/* Foreign Key restrictions prevent us from deleting this table because this table's PRIMARY KEY is also a Foreign key in two other tables.
-- Also a Foreign Key cannot exist if it doesn't also exist as a primary key in another table.
-- We would need to DROP the tables referencing this table first, or rmove the Foreign Key constraints to delete it. 
-- So,*/

-- DROP TABLE economic_indicators;
-- Then,

-- DROP TABLE basic_services;
-- Finally, delete the geographical_location table.

DROP TABLE geographical_location;


