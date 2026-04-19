# Contributing to One Piece Database System

Thank you for considering contributing to this project! Here are guidelines to help you get started.

## How to Contribute

### Reporting Bugs

If you find a bug, please open an issue with:
- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- MySQL and Python versions
- Error messages (if any)

### Suggesting Features

Feature suggestions are welcome! Please:
- Check existing issues first
- Describe the feature clearly
- Explain why it would be useful
- Provide examples if possible

### Code Contributions

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow existing code style
   - Add comments for complex logic
   - Update documentation if needed

4. **Test your changes**
   ```bash
   # Test database operations
   python src/app.py
   ```

5. **Commit with clear messages**
   ```bash
   git commit -m "Add: Description of feature"
   ```

6. **Push and create pull request**
   ```bash
   git push origin feature/your-feature-name
   ```

## Code Style Guidelines

### Python Code
- Follow PEP 8 style guide
- Use descriptive variable names
- Add docstrings to functions
- Handle exceptions appropriately
- Use parameterized queries (never string concatenation for SQL)

Example:
```python
def example_function(conn, param):
    """Brief description of what this does.
    
    Args:
        conn: Database connection object
        param: Description of parameter
        
    Returns:
        Description of return value
    """
    sql = "SELECT * FROM table WHERE column = %s"
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql, (param,))
            return cursor.fetchall()
    except pymysql.Error as e:
        print(f"Error: {e}")
        return None
```

### SQL Code
- Use uppercase for SQL keywords
- Indent complex queries properly
- Add comments for complex logic
- Always use parameterized queries in Python

Example:
```sql
-- Retrieve pirates with bounties
SELECT 
    p.FirstName,
    p.LastName,
    b.Amount
FROM Person p
INNER JOIN Pirate pir ON p.Person_ID = pir.Person_ID
LEFT JOIN Bounty b ON pir.Person_ID = b.Pirate_ID
WHERE p.Status = 'Active'
ORDER BY b.Amount DESC;
```

## Areas for Contribution

### High Priority
- Add unit tests for database operations
- Implement data validation functions
- Add export functionality (CSV, JSON)
- Create web interface alternative to CLI

### Medium Priority
- Add more complex analytical queries
- Implement backup/restore functionality
- Add configuration file support
- Improve error messages

### Low Priority
- Add more sample data
- Enhance CLI interface aesthetics
- Add query performance metrics
- Create data visualization features

## Database Schema Changes

If proposing schema changes:
1. Explain the rationale
2. Provide migration SQL scripts
3. Update `schema.sql`
4. Add corresponding data to `populate.sql`
5. Update documentation

Example PR description:
```
## Add Ship Table

### Rationale
Track pirate ships separately from organizations

### Changes
- New `Ship` table with foreign key to Organization
- Migration script in `migrations/001_add_ship.sql`
- Updated schema.sql and populate.sql
- Added 10 sample ships
- Updated README.md

### Testing
- Tested on MySQL 8.0
- All existing queries still work
- New query functions added
```

## Testing

Before submitting:
1. Test all menu options work
2. Verify transactions commit/rollback properly
3. Check for SQL injection vulnerabilities
4. Test with different user permissions
5. Verify documentation accuracy

## Documentation

Update documentation for:
- New features
- Changed behavior
- New dependencies
- Configuration options
- Breaking changes

## Community Guidelines

- Be respectful and constructive
- Help others in issues and discussions
- Give credit where due
- Follow the Code of Conduct

## Questions?

Feel free to:
- Open an issue for clarification
- Comment on existing issues
- Reach out to maintainers

Thank you for contributing! 🏴‍☠️
