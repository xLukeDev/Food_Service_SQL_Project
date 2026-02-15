# Food Service SQL Project

A comprehensive SQL Server database project for managing a food service business, including customer management, menu organization, order processing, and analytical queries.

---

## Table of Contents

- [English Version](#english-version)
  - [Overview](#overview)
  - [Features](#features)
  - [Database Schema](#database-schema)
  - [Prerequisites](#prerequisites)
  - [Getting Started](#getting-started)
  - [Project Structure](#project-structure)
  - [Database Components](#database-components)
  - [Python Integration](#python-integration)
  - [License](#license)
- [Wersja Polska](#wersja-polska)

---

## English Version

### Overview

This project implements a relational database system for a food service establishment using Microsoft SQL Server. It provides a complete solution for managing categories, menu items, customers, orders, and order details with built-in business logic through stored procedures, views, and Common Table Expressions (CTEs).

### Features

- Complete relational database schema with referential integrity
- Customer management with automated ID assignment using sequences
- Menu organization by categories
- Order tracking with status management
- Stored procedures for business logic operations
- Database views for simplified data access
- CTE examples for analytical queries
- Python integration for database operations
- Docker containerization for easy deployment

### Database Schema

The database consists of five core tables:

- **Categories**: Food category classification (Appetizers, Main Course, Desserts, Drinks)
- **Menu**: Menu items with pricing and category relationships
- **Customers**: Customer information and registration dates
- **Orders**: Order records with status tracking and total amounts
- **OrderDetails**: Line items connecting orders to menu dishes

### Prerequisites

- Docker and Docker Compose installed on your system
- Python 3.x (for Python integration scripts)
- pyodbc library (`pip install pyodbc python-dotenv`)

### Getting Started

#### 1. Start the Database Server

Use the included `docker-compose.yml` file to run the MS SQL Server database:

```bash
docker-compose up -d
```

This will start a Microsoft SQL Server 2022 container with the following configuration:
- Server port: 1433
- SA password: YourStrongPassword123!
- Persistent data volume

#### 2. Initialize the Database

Connect to the SQL Server instance and execute the initialization scripts in order:

```bash
# Connect to the database
docker exec -it mssql_server /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P 'YourStrongPassword123!'

# Or use any SQL client with connection string:
# Server: localhost,1433
# User: sa
# Password: YourStrongPassword123!
```

Execute the scripts:
1. `Init/create_tables.sql` - Creates database schema
2. `Init/data_init.sql` - Populates initial data

#### 3. Run Additional Components

Execute queries and procedures from the `Queries` and `CTE` directories as needed.

### Project Structure

```
Food_Service_SQL_Project/
├── Init/
│   ├── create_tables.sql       # Database schema creation
│   └── data_init.sql            # Initial data population
├── Queries/
│   ├── create_view_DishPopularity.sql
│   ├── find_client_who_spent_the_most.sql
│   ├── procedure_AddNewClient.sql
│   └── sequence_GetUserID.sql
├── CTE/
│   └── CTE_TodaySales.sql       # Sales analytics CTE
├── Pyhton Scripts/
│   ├── addNewUser.py            # Python integration example
│   └── .env                     # Database connection config
├── docker-compose.yml           # Database containerization
└── README.md
```

### Database Components

#### Tables
- **Categories**: Organizes menu items into logical groups
- **Menu**: Stores dishes with pricing information
- **Customers**: Maintains customer profiles and contact information
- **Orders**: Tracks customer orders with timestamps and status
- **OrderDetails**: Links orders to specific menu items with quantities

#### Stored Procedures
- **p_AddNewClient**: Adds new customers with duplicate email validation and automatic ID assignment

#### Sequences
- **s_GetUserID**: Generates unique customer identifiers

#### Views
- **DishPopularity**: Analyzes menu item popularity based on order frequency

#### Common Table Expressions
- **TodaySales**: Calculates daily sales metrics including total orders, revenue, and average order value

### Python Integration

The project includes Python scripts for database interaction:

#### Configuration
Create a `.env` file in the `Pyhton Scripts` directory with your database credentials:

```env
DB_DRIVER=ODBC Driver 18 for SQL Server -> U need to check your ODBC Driver version
DB_SERVER=localhost,1433
DB_NAME=YourDatabaseName
DB_USER=sa
DB_PASS=YourStrongPassword123!
```

#### Usage Example

```python
from addNewUser import add_new_client

# Add a new customer
customer_id = add_new_client("John", "Doe", "john.doe@example.com")
```

### License

This project is created for educational and demonstration purposes.

---

## Wersja Polska

### Przegląd

Ten projekt implementuje relacyjny system bazy danych dla zakładu gastronomicznego wykorzystując Microsoft SQL Server. Zapewnia kompleksowe rozwiązanie do zarządzania kategoriami, pozycjami menu, klientami, zamówieniami oraz szczegółami zamówień z wbudowaną logiką biznesową poprzez procedury składowane, widoki i Common Table Expressions (CTE).

### Funkcjonalności

- Kompletny schemat relacyjnej bazy danych z integralnością referencyjną
- Zarządzanie klientami z automatycznym przypisywaniem ID przy użyciu sekwencji
- Organizacja menu według kategorii
- Śledzenie zamówień z zarządzaniem statusem
- Procedury składowane dla operacji logiki biznesowej
- Widoki bazodanowe dla uproszczonego dostępu do danych
- Przykłady CTE dla zapytań analitycznych
- Integracja z Pythonem dla operacji bazodanowych
- Konteneryzacja Docker dla łatwego wdrożenia

### Schemat Bazy Danych

Baza danych składa się z pięciu głównych tabel:

- **Categories**: Klasyfikacja kategorii potraw (Przystawki, Danie główne, Desery, Napoje)
- **Menu**: Pozycje menu z cenami i powiązaniami kategorii
- **Customers**: Informacje o klientach i daty rejestracji
- **Orders**: Rekordy zamówień ze śledzeniem statusu i kwotami całkowitymi
- **OrderDetails**: Pozycje łączące zamówienia z daniami z menu

### Wymagania Wstępne

- Zainstalowany Docker i Docker Compose
- Python 3.x (dla skryptów integracyjnych)
- Biblioteka pyodbc (`pip install pyodbc python-dotenv`)

### Rozpoczęcie Pracy

#### 1. Uruchomienie Serwera Bazy Danych

Użyj dołączonego pliku `docker-compose.yml` aby uruchomić bazę danych MS SQL Server:

```bash
docker-compose up -d
```

To uruchomi kontener Microsoft SQL Server 2022 z następującą konfiguracją:
- Port serwera: 1433
- Hasło SA: YourStrongPassword123!
- Trwały wolumin danych

#### 2. Inicjalizacja Bazy Danych

Połącz się z instancją SQL Server i wykonaj skrypty inicjalizacyjne w kolejności:

```bash
# Połączenie z bazą danych
docker exec -it mssql_server /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P 'YourStrongPassword123!'

# Lub użyj dowolnego klienta SQL z connection string:
# Server: localhost,1433
# User: sa
# Password: YourStrongPassword123!
```

Wykonaj skrypty:
1. `Init/create_tables.sql` - Tworzy schemat bazy danych
2. `Init/data_init.sql` - Wypełnia początkowe dane

#### 3. Uruchomienie Dodatkowych Komponentów

Wykonuj zapytania i procedury z katalogów `Queries` oraz `CTE` w razie potrzeby.

### Struktura Projektu

```
Food_Service_SQL_Project/
├── Init/
│   ├── create_tables.sql       # Tworzenie schematu bazy danych
│   └── data_init.sql            # Wypełnienie początkowych danych
├── Queries/
│   ├── create_view_DishPopularity.sql
│   ├── find_client_who_spent_the_most.sql
│   ├── procedure_AddNewClient.sql
│   └── sequence_GetUserID.sql
├── CTE/
│   └── CTE_TodaySales.sql       # CTE analiza sprzedaży
├── Pyhton Scripts/
│   ├── addNewUser.py            # Przykład integracji z Pythonem
│   └── .env                     # Konfiguracja połączenia z bazą
├── docker-compose.yml           # Konteneryzacja bazy danych
└── README.md
```

### Komponenty Bazy Danych

#### Tabele
- **Categories**: Organizuje pozycje menu w logiczne grupy
- **Menu**: Przechowuje dania z informacjami o cenach
- **Customers**: Utrzymuje profile i dane kontaktowe klientów
- **Orders**: Śledzi zamówienia klientów z znacznikami czasu i statusem
- **OrderDetails**: Łączy zamówienia z konkretnymi pozycjami menu wraz z ilościami

#### Procedury Składowane
- **p_AddNewClient**: Dodaje nowych klientów z walidacją duplikatów emaili i automatycznym przypisywaniem ID

#### Sekwencje
- **s_GetUserID**: Generuje unikalne identyfikatory klientów

#### Widoki
- **DishPopularity**: Analizuje popularność pozycji menu na podstawie częstotliwości zamówień

#### Common Table Expressions
- **TodaySales**: Oblicza dzienne metryki sprzedaży, w tym łączną liczbę zamówień, przychody i średnią wartość zamówienia

### Integracja z Pythonem

Projekt zawiera skrypty Pythona do interakcji z bazą danych:

#### Konfiguracja
Utwórz plik `.env` w katalogu `Pyhton Scripts` z danymi dostępowymi do bazy:

```env
DB_DRIVER=ODBC Driver 18 for SQL Server -> Sprawdz swoja wersje sterownika ODBC
DB_SERVER=localhost,1433
DB_NAME=NazwaTwojejBazyDanych
DB_USER=sa
DB_PASS=YourStrongPassword123!
```

#### Przykład Użycia

```python
from addNewUser import add_new_client

# Dodanie nowego klienta
customer_id = add_new_client("Jan", "Kowalski", "jan.kowalski@example.com")
```

### Licencja

Ten projekt został stworzony w celach edukacyjnych i demonstracyjnych.
