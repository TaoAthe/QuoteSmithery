# QuoteSmithery

A PHP and MySQL quote site with quote browsing, an author page, and simple quote administration.

## Requirements

- PHP with the `mysqli` extension
- MySQL 8.0 or later

## Database setup

From PowerShell, import the included database and quote data:

```powershell
cmd /c "mysql -u root -p < database\setup.sql"
```

Set the connection settings in PowerShell before starting PHP:

```powershell
$env:MYSQL_HOST = "127.0.0.1"
$env:MYSQL_USER = "your_mysql_user"
$env:MYSQL_PASSWORD = "your_mysql_password"
$env:MYSQL_DATABASE = "myquotes"
```

## Run locally

From the project directory:

```powershell
php -d extension=mysqli -S 127.0.0.1:8000 -t htdocs
```

Open [http://127.0.0.1:8000](http://127.0.0.1:8000).

The login flow uses demonstration credentials in `htdocs\login.php`; replace it before deploying publicly.
