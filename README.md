# Personal Portfolio Website - Django + MySQL

Final Project: **Personal Portfolio Website using Python Django and MySQL Database**

Tech: Python, Django 5.2, HTML5, CSS3, JavaScript, Bootstrap 5, MySQL, Django Admin.

## Features
- Public website (single page): Home, About Me, Education, Skills, Projects, Experience (optional), Contact.
- Contact form saves visitor messages to the database.
- Admin Dashboard (`/admin/`): login/logout, manage Profile, Education, Skills, Projects, Experience and view Contact Messages.
- Database `db_portfolio` with models: Profile, Education, Skill, Project, Experience, ContactMessage.

## How to run (VS Code)

1. Open the folder `portfolio_project` in VS Code, then open the terminal (Ctrl + `).
2. Create and activate a virtual environment:
   ```
   python -m venv venv
   venv\Scripts\activate          (Windows)
   source venv/bin/activate       (macOS / Linux)
   ```
3. Install packages:
   ```
   pip install -r requirements.txt
   ```
4. Start MySQL and create the database (see `db_portfolio.sql`):
   ```
   mysql -u root -p -e "CREATE DATABASE db_portfolio CHARACTER SET utf8mb4;"
   ```
5. Open `config/settings.py`, find `DATABASES` and set your MySQL `USER` and `PASSWORD`
   (default: user `root`, empty password, host `127.0.0.1`, port `3306`).
6. Create tables:
   ```
   python manage.py makemigrations portfolio
   python manage.py migrate
   ```
7. Create the admin account:
   ```
   python manage.py createsuperuser
   ```
8. (Optional) Add demo data, which you can then edit in the admin:
   ```
   python manage.py seed_demo
   ```
9. Run the server:
   ```
   python manage.py runserver
   ```
   - Website: http://127.0.0.1:8000/
   - Admin:   http://127.0.0.1:8000/admin/

## Using the Admin Dashboard
1. Log in at `/admin/`.
2. **Profiles** -> add your profile once (name, photo, title, intro, biography, contact info).
3. **Education / Skills / Projects / Experiences** -> add, edit or delete entries.
4. **Contact messages** -> read visitor messages and mark them as read.
5. Click **Log out** (top right) when finished.

## Troubleshooting
- `mysqlclient` fails to install on Windows: upgrade pip (`python -m pip install --upgrade pip`) and retry;
  or install Python 3.11/3.12 (wheels are available).
- `Access denied for user 'root'`: fix `USER` / `PASSWORD` in `config/settings.py`.
- `Unknown database 'db_portfolio'`: run the SQL in `db_portfolio.sql` first.
- No MySQL at hand? Test quickly with SQLite: `set USE_SQLITE=1` (Windows CMD) or `export USE_SQLITE=1`, then migrate and run.

## Project structure
```
portfolio_project/
  manage.py, requirements.txt, db_portfolio.sql
  config/        -> settings, urls, wsgi/asgi
  portfolio/     -> models, views, forms, admin, urls, seed_demo command
  templates/     -> base.html, portfolio/home.html
  static/        -> css/style.css, js/main.js
  media/         -> uploaded photos (profile, projects)
```
