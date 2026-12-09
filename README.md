# sqlicitytables

SQL course exercises (module 3 activity): `UPDATE`, `ALTER TABLE ... ADD` and `ALTER TABLE ... DROP COLUMN` on a small `CUSTOMERS` table.

**Honest note:** coursework from 2017/2018. The data is auto-generated dummy data (fake names, phone numbers and emails), not real people.

## Files

| File | What it is |
| --- | --- |
| `mod3_city1.sql` / `.csv` | Table with the starting data (phpMyAdmin export) |
| `mod3_altertable.sql` / `.csv` | After adding a column |
| `mod3_droptable.sql` / `.csv` | After dropping the added column |
| `mod3_worddoc.docx` | The write-up with the activity prompts |

## How to run

Import any `.sql` file into MySQL (exported from MySQL 5.6 via phpMyAdmin 4.7):

```
mysql -u <user> -p <database> < mod3_city1.sql
```

Not verified: I did not import them into a database.
