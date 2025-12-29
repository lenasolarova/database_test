## README

### Database (POSTGRESQL)
Need to start postgres:

```console
sudo systemctl start postgresql
sudo systemctl status postgresql
```

And initialise the database for the first time

```console
psql -U postgres -d postgres
CREATE DATABASE university;
```


### Test suite
The test suite is based on pytest.

Use venv to run test:

```console
python -m venv venv
source venv/bin/activate

pip install -r requirements.txt
pytest -v
```

### Additional remarks
The assignment requires testing of "referential integrity" which means that every foreign key must refer to an existing primary key value in the linked table. Simply put, if we have a course referencing teacher with a teacher_id = T100, there has to be a teacher with teacher_id = T100 inside a TEACHER table.

The nice thing about POSTGRESQL is that it is automatically enforced when creating the tables with foreign keys such as the example with teacher_id inside a COURSE table 

```sql
FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
```
and it is also getting tested in 
```python
test_referential_integrity
```