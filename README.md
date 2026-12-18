# sqlicitytables

A SQL course activity (Module 3): update a column across a 100-row table, then add a column with `ALTER TABLE ... ADD` and remove it with `ALTER TABLE ... DROP`. Each step was saved from phpMyAdmin as a `.sql` dump and a `.csv` export.

| Files | What they hold |
| --- | --- |
| `mod3_city1.sql` / `.csv` | `mytable` after `UPDATE ... SET city = 'NY'` (100 rows) |
| `mod3_altertable.sql` / `.csv` | the same table with an added `DateOfBirth DATE` column |
| `mod3_droptable.sql` / `.csv` | the table after that column was dropped |
| `mod3_worddoc.docx` | the activity write-up with screenshots |

The names, phones, emails and companies are generated sample data.

## Try it

You need MySQL or MariaDB. The dumps do not create a database, so make one first:

```sh
mysql -u root -p -e "CREATE DATABASE dummy_tests"
mysql -u root -p dummy_tests < mod3_city1.sql
mysql -u root -p dummy_tests < sample/module3_activity.sql
```

`sample/module3_activity.sql` runs the three statements with a `SELECT` after each, so you can watch the table change. It is reconstructed from the dumps and the steps in the Word document.

There are no automated tests; the `SELECT` after each step in the sample file is the check.

Landing page: [docs/index.html](docs/index.html), a single static file.
