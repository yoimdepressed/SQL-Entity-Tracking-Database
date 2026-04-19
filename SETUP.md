# One Piece Database System - Setup Guide

## System Requirements

- **Operating System**: Windows, macOS, or Linux
- **MySQL**: Version 8.0 or higher
- **Python**: Version 3.8 or higher
- **Storage**: At least 100MB free space

## Step-by-Step Setup

### 1. Install MySQL

#### Windows
- Download MySQL Installer from [mysql.com](https://dev.mysql.com/downloads/installer/)
- Run the installer and choose "Developer Default"
- Set a root password during installation

#### macOS
```bash
brew install mysql
brew services start mysql
```

#### Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install mysql-server
sudo systemctl start mysql
```

### 2. Verify MySQL Installation
```bash
mysql --version
```
Should output: `mysql  Ver 8.0.xx`

### 3. Clone Repository
```bash
git clone https://github.com/yourusername/one-piece-database-system.git
cd one-piece-database-system
```

### 4. Set Up Python Environment (Recommended)

#### Using venv
```bash
# Create virtual environment
python -m venv venv

# Activate it
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate
```

#### Install Dependencies
```bash
pip install -r requirements.txt
```

### 5. Initialize Database

#### Option A: Quick Setup (Root User)
```bash
mysql -u root -p < src/schema.sql
mysql -u root -p < src/populate.sql
```

#### Option B: Dedicated User (Production-like)
```bash
# Login to MySQL
mysql -u root -p

# Run these commands in MySQL:
CREATE USER 'pirate_king'@'localhost' IDENTIFIED BY 'onepiece123';
GRANT ALL PRIVILEGES ON mini_world_db.* TO 'pirate_king'@'localhost';
FLUSH PRIVILEGES;
EXIT;

# Then initialize database
mysql -u pirate_king -p < src/schema.sql
mysql -u pirate_king -p < src/populate.sql
```

### 6. Verify Database Setup
```bash
mysql -u root -p mini_world_db -e "SELECT COUNT(*) FROM Person;"
```
Should return approximately 60 characters.

### 7. Run Application
```bash
python src/app.py
```

Enter your MySQL credentials when prompted.

## Troubleshooting

### MySQL Connection Issues
**Problem**: `Access denied for user`
**Solution**: Verify username/password, check MySQL is running
```bash
# Check if MySQL is running
# Windows:
Get-Service MySQL80

# macOS:
brew services list | grep mysql

# Linux:
sudo systemctl status mysql
```

### Module Not Found
**Problem**: `ModuleNotFoundError: No module named 'pymysql'`
**Solution**: Install requirements
```bash
pip install -r requirements.txt
```

### Database Already Exists
**Problem**: `ERROR 1007: Can't create database 'mini_world_db'; database exists`
**Solution**: Drop existing database first
```bash
mysql -u root -p -e "DROP DATABASE mini_world_db;"
mysql -u root -p < src/schema.sql
```

### Permission Issues
**Problem**: `ERROR 1142: INSERT command denied`
**Solution**: Grant proper privileges
```sql
GRANT ALL PRIVILEGES ON mini_world_db.* TO 'your_user'@'localhost';
FLUSH PRIVILEGES;
```

## Configuration

### Custom Database Settings

If you want to use different database credentials, edit `src/app.py`:

```python
# Find these lines (around line 6-7)
DB_HOST = 'localhost'
DB_NAME = 'mini_world_db'

# Change to your settings:
DB_HOST = 'your_host'
DB_NAME = 'your_database'
```

## Quick Test Commands

After setup, verify everything works:

```python
# In Python terminal
python src/app.py

# Select menu option 1 to view pirates
# Select menu option 2 and search for "Luffy"
# Select menu option 0 to exit
```

## Resetting Database

To completely reset to fresh state:

```bash
mysql -u root -p -e "DROP DATABASE IF EXISTS mini_world_db;"
mysql -u root -p < src/schema.sql
mysql -u root -p < src/populate.sql
```

## Next Steps

- Read [README.md](README.md) for feature details
- Explore SQL files in `src/` directory
- Try all 11 menu options in the application
- Modify data and see transaction management in action

## Support

For issues or questions:
1. Check this guide's troubleshooting section
2. Review error messages carefully
3. Open an issue on GitHub with:
   - Operating system
   - MySQL version
   - Python version
   - Error message
   - Steps to reproduce
