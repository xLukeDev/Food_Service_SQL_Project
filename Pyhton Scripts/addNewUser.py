import os
from dotenv import load_dotenv
import pyodbc

import os
import pyodbc
from dotenv import load_dotenv

load_dotenv()


def add_new_client(first_name, last_name, email):
    # Parametry połączenia z .env
    conn_str = (
        f"DRIVER={os.getenv('DB_DRIVER')};"
        f"SERVER={os.getenv('DB_SERVER')};"
        f"DATABASE={os.getenv('DB_NAME')};"
        f"UID={os.getenv('DB_USER')};"
        f"PWD={os.getenv('DB_PASS')};"
        "Encrypt=yes;"
        "TrustServerCertificate=yes;"
    )

    try:
        with pyodbc.connect(conn_str) as conn:
            cursor = conn.cursor()
            sql = "{CALL p_AddNewClient (?, ?, ?)}"
            params = (first_name, last_name, email)

            cursor.execute(sql, params)

            while cursor.description is None: #Skipujemy wywolania typu ,,X ROW AFFECTED''
                if not cursor.nextset():
                    break

            if cursor.description is not None:
                row = cursor.fetchone()
                if row:
                    print(f"Sukces! ID: {row[0]}")
                else:
                    print("Brak danych (procedura nie zwróciła ID).")
            else:
                print("Procedura zakończona bez zwrócenia zestawu wyników.")

            # Sprawdzamy, czy procedura zwróciła ID (SELECT @NewUserID)
            row = cursor.fetchone()

            if row:
                print(f"Sukces! Nowy klient dodany z ID: {row.AssignedID}")
                return row.AssignedID
            else:
                return None

    except Exception as e:
        print(f"Wystąpił błąd: {e}")
        return None


# Testowe wywołanie
if __name__ == "__main__":
    add_new_client("Kamil", "Kowalski", "kamil.kowalski@example.com")