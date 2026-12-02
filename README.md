# QuoteSmithery

A PHP and MySQL quote site with quote browsing, an author page, and simple quote administration.

## Run with Docker (recommended)

Install Docker Desktop, unzip the project, open a terminal in the project folder, and run:

```powershell
docker compose up --build
```

Open [http://localhost:8000](http://localhost:8000). Docker starts the PHP site and MySQL database; the included quotes load automatically on the first run. Keep the terminal open while using the site. Press `Ctrl+C` to stop it, or run `docker compose down` in another terminal.

The database is stored in a Docker volume, so it remains between runs. To use a different local port, set it before starting:

```powershell
$env:APP_PORT = "8001"
docker compose up --build
```

## Run with local PHP and MySQL

Requirements: PHP with the `mysqli` extension and MySQL 8.0 or later.

Import the included database and quote data from PowerShell:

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

The login flow uses demonstration credentials in `htdocs\login.php`; replace them before deploying publicly.
