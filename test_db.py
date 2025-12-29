import psycopg2
import pytest


def run_sql_file(conn, path):
    with open(path) as f:
        cur = conn.cursor()
        cur.execute(f.read())
        conn.commit()
        cur.close()


@pytest.fixture(scope="function")
def db_conn():
    """
    Creates a fresh database state for each test.
    """
    conn = psycopg2.connect(
        dbname="university",
        user="postgres",
        password="yourpassword",
        host="localhost",
        port="5432"
    )

    # Reset schema and data
    run_sql_file(conn, "tables.sql")
    run_sql_file(conn, "data.sql")

    yield conn
    conn.close()


@pytest.fixture
def cur(db_conn):
    """
    Provides a cursor for a test.
    """
    cursor = db_conn.cursor()
    yield cursor
    cursor.close()

#--------------------TESTS----------------------
def test_select_student(cur):
    cur.execute(
        "SELECT student_name FROM student WHERE student_id = 1004;"
    )
    result = cur.fetchone()
    # need to check result[0] as a tuple is returned similar to ('Ben Turner',)
    assert result[0] == "Anas Ali"


def test_invalid_score(cur):
    with pytest.raises(psycopg2.errors.CheckViolation):
        cur.execute("""
            INSERT INTO student
            VALUES (9999, 'Eve', 150, 'No', '2002-01-01');
        """)


def test_referential_integrity(cur):
    # inserting foreign key with no matching primary key = FAIL
    with pytest.raises(psycopg2.errors.ForeignKeyViolation):
        cur.execute("""
            INSERT INTO course
            VALUES (9999, 'Law', 'B1', 'NO_TEACHER');
        """)

    # RESET TRANSACTION AFTER FAILURE (just SQL things)
    cur.connection.rollback()

    # insert matching primary key
    cur.execute("""
        INSERT INTO teacher
        VALUES ('NO_TEACHER', 'Mr. Existing');
    """)

    # reinserting foreign key now that PK exists = SUCCESS
    cur.execute("""
        INSERT INTO course
        VALUES (9999, 'Law', 'B1', 'NO_TEACHER');
    """)

