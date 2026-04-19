import pymysql
import pymysql.cursors
import sys
import getpass

# Database Configuration
DB_HOST = 'localhost'
DB_NAME = 'mini_world_db'

def get_db_connection(username, password):
    """Establishes a connection to the MySQL database."""
    try:
        connection = pymysql.connect(
            host=DB_HOST,
            user=username,
            password=password,
            database=DB_NAME,
            cursorclass=pymysql.cursors.DictCursor,
            autocommit=False  # We will manually commit transactions for WRITE ops
        )
        print("\n[Success] Connected to the Celestial Balance Ledger.")
        return connection
    except pymysql.Error as e:
        print(f"\n[Error] Connection failed: {e}")
        return None

# --- READ OPERATIONS (5 Required) ---

def read_all_pirates(conn):
    """1. READ: Retrieve all Pirates with their Bounties (Complex JOIN with subquery)."""
    # This joins Person, Pirate, and Bounty tables, showing the most recent bounty for each pirate
    sql = """
    SELECT p.FirstName, p.LastName, pir.Epithet, b.Amount AS Current_Bounty
    FROM Person p
    JOIN Pirate pir ON p.Person_ID = pir.Person_ID
    LEFT JOIN Bounty b ON pir.Person_ID = b.Pirate_ID 
        AND b.Date_Issued = (
            SELECT MAX(Date_Issued) 
            FROM Bounty 
            WHERE Pirate_ID = pir.Person_ID
        )
    ORDER BY b.Amount DESC;
    """
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql)
            results = cursor.fetchall()
            print("\n--- HIGH VALUE TARGETS (PIRATES) ---")
            if not results:
                print("No pirates found.")
            for row in results:
                # Formatting bounty with commas
                bounty = f"{row['Current_Bounty']:,}" if row['Current_Bounty'] else "Unknown"
                print(f"Name: {row['FirstName']} {row['LastName']} | Epithet: '{row['Epithet']}' | Bounty: {bounty}")
    except pymysql.Error as e:
        print(f"Error: {e}")

def search_person_by_name(conn):
    """2. READ: Search for a Person by partial name match with comprehensive details (Parameterized)."""
    search_term = input("Enter name to search: ").strip()
    
    # Comprehensive query with multiple LEFT JOINs to get all person details
    sql = """
    SELECT 
        p.Person_ID,
        p.FirstName,
        p.LastName,
        p.D_Initial_Flag,
        p.Date_of_Birth,
        p.Status,
        p.Is_Awakened,
        t.Name AS Home_Territory,
        t.Sea_Name,
        pir.Epithet AS Pirate_Epithet,
        pir.Crew_Role AS Pirate_Role,
        m.Rank_Title AS Marine_Rank,
        m.Justice_Type,
        r.Person_ID AS Is_Revolutionary,
        cd.Person_ID AS Is_Celestial_Dragon,
        df.Official_Name AS Devil_Fruit,
        df.Type AS Fruit_Type,
        df.Description AS Fruit_Description,
        GROUP_CONCAT(DISTINCT ph.Haki_Type SEPARATOR ', ') AS Haki_Types,
        o.Org_Name AS Organization,
        a.Role AS Org_Role,
        (SELECT Amount FROM Bounty WHERE Pirate_ID = p.Person_ID ORDER BY Date_Issued DESC LIMIT 1) AS Current_Bounty,
        s.Name AS Sword_Name,
        s.Grade AS Sword_Grade
    FROM Person p
    LEFT JOIN Territory t ON p.Home_Territory_ID = t.Territory_ID
    LEFT JOIN Pirate pir ON p.Person_ID = pir.Person_ID
    LEFT JOIN Marine m ON p.Person_ID = m.Person_ID
    LEFT JOIN Revolutionary r ON p.Person_ID = r.Person_ID
    LEFT JOIN Celestial_Dragon cd ON p.Person_ID = cd.Person_ID
    LEFT JOIN Devil_Fruit df ON p.Person_ID = df.Current_User_ID
    LEFT JOIN Person_Haki ph ON p.Person_ID = ph.Person_ID
    LEFT JOIN Affiliation a ON p.Person_ID = a.Person_ID AND a.End_Date IS NULL
    LEFT JOIN Organization o ON a.Org_ID = o.Org_ID
    LEFT JOIN Sword s ON p.Person_ID = s.Current_Wielder_ID
    WHERE p.FirstName LIKE %s OR p.LastName LIKE %s
    GROUP BY p.Person_ID, p.FirstName, p.LastName, p.D_Initial_Flag, p.Date_of_Birth, 
             p.Status, p.Is_Awakened, t.Name, t.Sea_Name, pir.Epithet, pir.Crew_Role,
             m.Rank_Title, m.Justice_Type, r.Person_ID, cd.Person_ID, df.Official_Name,
             df.Type, df.Description, o.Org_Name, a.Role, s.Name, s.Grade
    ORDER BY p.Person_ID;
    """
    args = (f"%{search_term}%", f"%{search_term}%")
    
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql, args)
            results = cursor.fetchall()
            if not results:
                print(f"No records found for '{search_term}'.")
            else:
                print(f"\n{'='*80}")
                print(f"SEARCH RESULTS FOR '{search_term}' - {len(results)} person(s) found")
                print(f"{'='*80}")
                
                for row in results:
                    full_name = f"{row['FirstName']} {row['LastName'] if row['LastName'] else ''}"
                    if row['D_Initial_Flag']:
                        full_name = f"{row['FirstName']} D. {row['LastName'] if row['LastName'] else ''}"
                    
                    print(f"\nPERSON ID: {row['Person_ID']}")
                    print(f"   Name: {full_name.strip()}")
                    
                    # Classification
                    classifications = []
                    if row['Pirate_Epithet']:
                        classifications.append(f"Pirate ('{row['Pirate_Epithet']}')")
                    if row['Marine_Rank']:
                        classifications.append(f"Marine ({row['Marine_Rank']})")
                    if row['Is_Revolutionary']:
                        classifications.append("Revolutionary")
                    if row['Is_Celestial_Dragon']:
                        classifications.append("Celestial Dragon")
                    
                    if classifications:
                        print(f"   Classification: {' | '.join(classifications)}")
                    
                    # Basic Info
                    print(f"   Status: {row['Status']}")
                    print(f"   Date of Birth: {row['Date_of_Birth']}")
                    print(f"   Home Territory: {row['Home_Territory']} ({row['Sea_Name']})")
                    
                    # Organization & Role
                    if row['Organization']:
                        print(f"   Organization: {row['Organization']} - {row['Org_Role']}")
                    if row['Pirate_Role']:
                        print(f"   Crew Role: {row['Pirate_Role']}")
                    if row['Justice_Type']:
                        print(f"   Justice Philosophy: {row['Justice_Type']}")
                    
                    # Powers & Abilities
                    if row['Devil_Fruit']:
                        awakened = " [AWAKENED]" if row['Is_Awakened'] else ""
                        print(f"   Devil Fruit: {row['Devil_Fruit']} ({row['Fruit_Type']}){awakened}")
                        print(f"   └─ {row['Fruit_Description']}")
                    
                    if row['Haki_Types']:
                        print(f"   Haki: {row['Haki_Types']}")
                    
                    if row['Sword_Name']:
                        print(f"   Sword: {row['Sword_Name']} ({row['Sword_Grade']})")
                    
                    # Bounty (for pirates)
                    if row['Current_Bounty']:
                        bounty_str = f"{int(row['Current_Bounty']):,}"
                        print(f"   Current Bounty: B{bounty_str}")

                    print(f"   {'-'*76}")
                    
    except pymysql.Error as e:
        print(f"Error: {e}")

def find_devil_fruit_users(conn):
    """3. READ: Find all Devil Fruit users and their fruit info."""
    sql = """
    SELECT p.FirstName, p.LastName, df.Official_Name, df.Type
    FROM Person p
    JOIN Devil_Fruit df ON p.Person_ID = df.Current_User_ID;
    """
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql)
            results = cursor.fetchall()
            print("\n--- KNOWN DEVIL FRUIT USERS ---")
            for row in results:
                print(f"User: {row['FirstName']} {row['LastName']} -> Fruit: {row['Official_Name']} (Type: {row['Type']})")
    except pymysql.Error as e:
        print(f"Error: {e}")

def list_marines_by_rank(conn):
    """4. READ: Filter Marines by Rank."""
    rank = input("Enter Rank (e.g., Fleet Admiral, Vice Admiral): ").strip()
    sql = """
    SELECT p.FirstName, p.LastName, m.Rank_Title, m.Justice_Type
    FROM Person p
    JOIN Marine m ON p.Person_ID = m.Person_ID
    WHERE m.Rank_Title = %s;
    """
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql, (rank,))
            results = cursor.fetchall()
            if not results:
                print(f"No Marines found with rank '{rank}'.")
            else:
                print(f"\n--- MARINES: {rank} ---")
                for row in results:
                    print(f"{row['FirstName']} {row['LastName']} (Justice: {row['Justice_Type']})")
    except pymysql.Error as e:
        print(f"Error: {e}")

def get_organization_territories(conn):
    """5. READ: List all territories controlled by a specific Organization."""
    org_name = input("Enter Organization Name (e.g., Beast Pirates): ").strip()
    sql = """
    SELECT t.Name, t.Sea_Name
    FROM Territory t
    JOIN Controls c ON t.Territory_ID = c.Territory_ID
    JOIN Organization o ON c.Org_ID = o.Org_ID
    WHERE o.Org_Name = %s;
    """
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql, (org_name,))
            results = cursor.fetchall()
            if not results:
                print(f"No territories found under control of '{org_name}'.")
            else:
                print(f"\n--- TERRITORIES CONTROLLED BY {org_name} ---")
                for row in results:
                    print(f"- {row['Name']} (Located in: {row['Sea_Name']})")
    except pymysql.Error as e:
        print(f"Error: {e}")

def get_organization_statistics(conn):
    """6. READ: Advanced query with aggregation - Get organization power statistics."""
    # Complex query using COUNT, GROUP BY, HAVING, and multiple JOINs
    sql = """
    SELECT 
        o.Org_Name,
        o.Org_Type,
        COUNT(DISTINCT a.Person_ID) as Active_Members,
        COUNT(DISTINCT c.Territory_ID) as Territories_Controlled,
        COALESCE(SUM(b.Amount), 0) as Total_Bounties
    FROM Organization o
    LEFT JOIN Affiliation a ON o.Org_ID = a.Org_ID 
        AND a.End_Date IS NULL
    LEFT JOIN Controls c ON o.Org_ID = c.Org_ID
    LEFT JOIN Pirate pir ON a.Person_ID = pir.Person_ID
    LEFT JOIN Bounty b ON pir.Person_ID = b.Pirate_ID
        AND b.Date_Issued = (
            SELECT MAX(Date_Issued) 
            FROM Bounty 
            WHERE Pirate_ID = pir.Person_ID
        )
    GROUP BY o.Org_ID, o.Org_Name, o.Org_Type
    HAVING Active_Members > 0
    ORDER BY Total_Bounties DESC, Active_Members DESC;
    """
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql)
            results = cursor.fetchall()
            print("\n--- ORGANIZATION POWER RANKINGS ---")
            if not results:
                print("No organizations found.")
            else:
                for row in results:
                    bounties = f"{row['Total_Bounties']:,}" if row['Total_Bounties'] else "0"
                    print(f"\n{row['Org_Name']} ({row['Org_Type']})")
                    print(f"  Active Members: {row['Active_Members']}")
                    print(f"  Territories: {row['Territories_Controlled']}")
                    print(f"  Combined Bounties: {bounties}")
    except pymysql.Error as e:
        print(f"Error: {e}")

def get_bounty_evolution(conn):
    """7. READ: Track bounty evolution timeline for a pirate with percentage increases."""
    print("\n--- BOUNTY EVOLUTION TRACKER ---")
    search_name = input("Enter Pirate Name (First or Last): ").strip()
    
    # Complex query with self-join to calculate percentage increases between consecutive bounties
    sql = """
    SELECT 
        p.FirstName,
        p.LastName,
        pir.Epithet,
        b1.Date_Issued,
        b1.Amount as Current_Bounty,
        b2.Amount as Previous_Bounty,
        CASE 
            WHEN b2.Amount IS NOT NULL AND b2.Amount > 0 
            THEN ROUND(((b1.Amount - b2.Amount) / b2.Amount) * 100, 2)
            ELSE NULL
        END as Percentage_Increase,
        (SELECT COUNT(*) FROM Bounty WHERE Pirate_ID = p.Person_ID AND Date_Issued <= b1.Date_Issued) as Bounty_Number
    FROM Person p
    JOIN Pirate pir ON p.Person_ID = pir.Person_ID
    JOIN Bounty b1 ON pir.Person_ID = b1.Pirate_ID
    LEFT JOIN Bounty b2 ON b1.Pirate_ID = b2.Pirate_ID 
        AND b2.Date_Issued = (
            SELECT MAX(Date_Issued) 
            FROM Bounty 
            WHERE Pirate_ID = b1.Pirate_ID 
            AND Date_Issued < b1.Date_Issued
        )
    WHERE p.FirstName LIKE %s OR p.LastName LIKE %s
    ORDER BY p.Person_ID, b1.Date_Issued;
    """
    
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql, (f"%{search_name}%", f"%{search_name}%"))
            results = cursor.fetchall()
            
            if not results:
                print(f"No bounty records found for '{search_name}'.")
            else:
                # Group results by pirate
                current_pirate = None
                total_increase = 0
                first_bounty = 0
                
                for row in results:
                    pirate_name = f"{row['FirstName']} {row['LastName'] if row['LastName'] else ''} '{row['Epithet']}'"
                    
                    if current_pirate != pirate_name:
                        if current_pirate is not None:
                            # Print summary for previous pirate
                            print(f"\n   TOTAL GROWTH: B{first_bounty:,} -> B{last_bounty:,} ({total_increase:.2f}% overall)")
                            print(f"   {'='*76}")
                        
                        current_pirate = pirate_name
                        first_bounty = row['Current_Bounty']
                        total_increase = 0
                        
                        print(f"\n{'='*80}")
                        print(f"PIRATE: {pirate_name}")
                        print(f"{'='*80}")
                    
                    # Format bounty amounts
                    current = f"B{row['Current_Bounty']:,}"
                    
                    # Build the timeline entry
                    timeline = f"   [{row['Bounty_Number']}] {row['Date_Issued']} -> {current}"
                    
                    # Add percentage increase if available
                    if row['Previous_Bounty'] is not None:
                        prev = f"B{row['Previous_Bounty']:,}"
                        increase = row['Percentage_Increase']
                        arrow = "UP" if increase > 0 else ""
                        timeline += f"  {arrow} +{increase}% (from {prev})"
                        
                        # Calculate total increase percentage
                        if first_bounty > 0:
                            total_increase = ((row['Current_Bounty'] - first_bounty) / first_bounty) * 100
                    else:
                        timeline += "  FIRST BOUNTY"
                    
                    print(timeline)
                    last_bounty = row['Current_Bounty']
                
                # Print summary for last pirate
                if current_pirate is not None and first_bounty > 0:
                    print(f"\n   TOTAL GROWTH: B{first_bounty:,} -> B{last_bounty:,} ({total_increase:.2f}% overall)")
                    print(f"   {'='*76}")
                    
    except pymysql.Error as e:
        print(f"Error: {e}")

def get_strongest_crews(conn):
    """8. READ: Rank pirate crews by combined power metrics (bounties, devil fruits, haki, awakened)."""
    # Advanced aggregation query with multiple metrics and calculated power score
    sql = """
    SELECT 
        o.Org_Name,
        COUNT(DISTINCT a.Person_ID) as Total_Members,
        COALESCE(SUM(b.Amount), 0) as Total_Bounties,
        COUNT(DISTINCT df.Fruit_ID) as Devil_Fruit_Users,
        COUNT(DISTINCT CASE WHEN p.Is_Awakened = TRUE THEN p.Person_ID END) as Awakened_Users,
        COUNT(DISTINCT ph.Person_ID) as Haki_Users,
        COUNT(DISTINCT CASE WHEN ph.Haki_Type = 'Conquerors' THEN ph.Person_ID END) as Conquerors_Haki_Users,
        -- Power Score Calculation: 
        -- Bounties (in billions) + (DF Users * 100) + (Awakened * 200) + (Haki Users * 50) + (Conquerors * 150)
        ROUND(
            (COALESCE(SUM(b.Amount), 0) / 1000000000) +
            (COUNT(DISTINCT df.Fruit_ID) * 100) +
            (COUNT(DISTINCT CASE WHEN p.Is_Awakened = TRUE THEN p.Person_ID END) * 200) +
            (COUNT(DISTINCT ph.Person_ID) * 50) +
            (COUNT(DISTINCT CASE WHEN ph.Haki_Type = 'Conquerors' THEN ph.Person_ID END) * 150),
            2
        ) as Power_Score
    FROM Organization o
    JOIN Affiliation a ON o.Org_ID = a.Org_ID 
        AND a.End_Date IS NULL
    JOIN Person p ON a.Person_ID = p.Person_ID
    LEFT JOIN Pirate pir ON p.Person_ID = pir.Person_ID
    LEFT JOIN Bounty b ON pir.Person_ID = b.Pirate_ID
        AND b.Date_Issued = (
            SELECT MAX(Date_Issued) 
            FROM Bounty 
            WHERE Pirate_ID = pir.Person_ID
        )
    LEFT JOIN Devil_Fruit df ON p.Person_ID = df.Current_User_ID
    LEFT JOIN Person_Haki ph ON p.Person_ID = ph.Person_ID
    WHERE o.Org_Type = 'Pirate Crew'
    GROUP BY o.Org_ID, o.Org_Name
    HAVING Total_Members > 0
    ORDER BY Power_Score DESC, Total_Bounties DESC
    LIMIT 15;
    """
    
    try:
        with conn.cursor() as cursor:
            cursor.execute(sql)
            results = cursor.fetchall()
            
            print("\n" + "="*80)
            print("STRONGEST PIRATE CREWS POWER RANKINGS")
            print("="*80)
            print(f"\n{'Rank':<6}{'Crew Name':<30}{'Power':<10}{'Members':<10}{'Total Bounty':<20}")
            print("-"*80)
            
            if not results:
                print("No pirate crews found.")
            else:
                rank = 1
                for row in results:
                    bounty_str = f"B{row['Total_Bounties']:,}" if row['Total_Bounties'] > 0 else "B0"
                    
                    print(f"{rank:<6}{row['Org_Name']:<30}{row['Power_Score']:<10.0f}{row['Total_Members']:<10}{bounty_str:<20}")
                    
                    # Detailed breakdown
                    details = []
                    if row['Devil_Fruit_Users'] > 0:
                        details.append(f"{row['Devil_Fruit_Users']} DF")
                    if row['Awakened_Users'] > 0:
                        details.append(f"{row['Awakened_Users']} Awakened")
                    if row['Haki_Users'] > 0:
                        details.append(f"{row['Haki_Users']} Haki")
                    if row['Conquerors_Haki_Users'] > 0:
                        details.append(f"{row['Conquerors_Haki_Users']} Conquerors")
                    
                    if details:
                        print(f"      Details: {' | '.join(details)}")
                    
                    rank += 1
                
                print("\n" + "="*80)
                
    except pymysql.Error as e:
        print(f"Error: {e}")

# --- WRITE OPERATIONS (3 Required) ---

def add_new_intel_report(conn):
    """1. WRITE (INSERT): Add a new intelligence report with validation."""
    print("\n--- FILE NEW INTEL REPORT ---")
    try:
        # Input validation for Agent ID
        agent_id_input = input("Enter Filing Agent ID (Integer): ").strip()
        try:
            agent_id = int(agent_id_input)
        except ValueError:
            print(f"[Error] Invalid input: '{agent_id_input}' is not a valid integer.")
            return
        
        # Check if Agent exists in Person table
        check_agent_sql = "SELECT Person_ID, FirstName, LastName FROM Person WHERE Person_ID = %s"
        with conn.cursor() as cursor:
            cursor.execute(check_agent_sql, (agent_id,))
            agent = cursor.fetchone()
            if not agent:
                print(f"[Error] Agent ID {agent_id} does not exist in the database.")
                print("Hint: Use option 2 to search for valid Person IDs.")
                return
            else:
                print(f"Agent Found: {agent['FirstName']} {agent['LastName'] if agent['LastName'] else ''}")
        
        # Input validation for Report Serial Number
        report_sno_input = input("Enter Report SNo (Integer): ").strip()
        try:
            report_sno = int(report_sno_input)
        except ValueError:
            print(f"[Error] Invalid input: '{report_sno_input}' is not a valid integer.")
            return
        
        # Check for duplicate PRIMARY KEY
        check_duplicate_sql = "SELECT Report_SNo FROM Intel_Report WHERE Filing_Agent_ID = %s AND Report_SNo = %s"
        with conn.cursor() as cursor:
            cursor.execute(check_duplicate_sql, (agent_id, report_sno))
            if cursor.fetchone():
                print(f"[Error] Report already exists: Agent {agent_id} already filed Report #{report_sno}")
                print("Please use a different Report Serial Number.")
                return
        
        # Get report content
        text = input("Enter Report Content: ").strip()
        if not text:
            print("[Error] Report content cannot be empty.")
            return
        
        # INSERT operation using parameterized query for security
        sql = """
        INSERT INTO Intel_Report (Filing_Agent_ID, Report_SNo, Report_Text)
        VALUES (%s, %s, %s)
        """
        with conn.cursor() as cursor:
            cursor.execute(sql, (agent_id, report_sno, text))
        conn.commit()  # Manually commit the transaction
        print(f"[Success] Intelligence Report #{report_sno} filed by Agent {agent_id}.")
        
    except pymysql.Error as e:
        conn.rollback()  # Rollback if there's an error
        print(f"[Error] Database error: {e}")

def update_person_status(conn):
    """2. WRITE (UPDATE): Change a person's status with validation."""
    print("\n--- UPDATE PERSON STATUS ---")
    
    # Input validation for Person ID
    target_id_input = input("Enter Person ID to update: ").strip()
    try:
        target_id = int(target_id_input)
    except ValueError:
        print(f"[Error] Invalid input: '{target_id_input}' is not a valid integer.")
        return
    
    # Check if Person exists and show current status
    check_person_sql = "SELECT Person_ID, FirstName, LastName, Status FROM Person WHERE Person_ID = %s"
    try:
        with conn.cursor() as cursor:
            cursor.execute(check_person_sql, (target_id,))
            person = cursor.fetchone()
            if not person:
                print(f"[Error] Person ID {target_id} does not exist in the database.")
                print("Hint: Use option 2 to search for valid Person IDs.")
                return
            else:
                print(f"\nPerson Found: {person['FirstName']} {person['LastName'] if person['LastName'] else ''}")
                print(f"Current Status: {person['Status']}")
        
        # Show valid status options
        print("\nValid Status Options:")
        print("  1. Active")
        print("  2. Deceased")
        print("  3. Incapacitated")
        print("  4. Erased")
        
        new_status = input("\nEnter new status (exact match required): ").strip()
        
        # Validate status against ENUM values
        valid_statuses = ['Active', 'Deceased', 'Incapacitated', 'Erased']
        if new_status not in valid_statuses:
            print(f"[Error] Invalid status: '{new_status}'")
            print(f"Must be one of: {', '.join(valid_statuses)}")
            return
        
        # Confirm if same status
        if new_status == person['Status']:
            print(f"[Warning] Person already has status '{new_status}'. No change needed.")
            return
        
        # UPDATE operation with parameterized query
        sql = "UPDATE Person SET Status = %s WHERE Person_ID = %s"
        
        with conn.cursor() as cursor:
            cursor.execute(sql, (new_status, target_id))
            conn.commit()  # Commit the change
            print(f"[Success] Person ID {target_id} status updated: {person['Status']} -> {new_status}")
            
    except pymysql.Error as e:
        conn.rollback()  # Rollback on error
        print(f"[Error] Database error: {e}")

def delete_territory(conn):
    """3. WRITE (DELETE): Remove a territory with cascade warnings and confirmation."""
    print("\n--- ERASE TERRITORY (BUSTER CALL) ---")
    print("WARNING: This operation will permanently delete the territory and affect related records!")
    
    t_name = input("\nEnter Territory Name to ERASE: ").strip()
    
    if not t_name:
        print("[Error] Territory name cannot be empty.")
        return
    
    try:
        # Check if territory exists and show details
        check_territory_sql = """
        SELECT Territory_ID, Name, Sea_Name, Political_Status 
        FROM Territory 
        WHERE Name = %s
        """
        with conn.cursor() as cursor:
            cursor.execute(check_territory_sql, (t_name,))
            territory = cursor.fetchone()
            
            if not territory:
                print(f"[Error] Territory '{t_name}' not found in database.")
                print("Hint: Territory names are case-sensitive. Use option 5 to view territories.")
                return
            
            territory_id = territory['Territory_ID']
            print(f"\nTerritory Found:")
            print(f"  ID: {territory_id}")
            print(f"  Name: {territory['Name']}")
            print(f"  Sea: {territory['Sea_Name']}")
            print(f"  Status: {territory['Political_Status']}")
        
        # Check cascade impact - People with this as home territory
        check_people_sql = """
        SELECT COUNT(*) as count, GROUP_CONCAT(FirstName SEPARATOR ', ') as names
        FROM Person 
        WHERE Home_Territory_ID = %s
        """
        with conn.cursor() as cursor:
            cursor.execute(check_people_sql, (territory_id,))
            people_impact = cursor.fetchone()
        
        # Check cascade impact - Organizations controlling this territory
        check_orgs_sql = """
        SELECT COUNT(*) as count, GROUP_CONCAT(o.Org_Name SEPARATOR ', ') as orgs
        FROM Controls c
        JOIN Organization o ON c.Org_ID = o.Org_ID
        WHERE c.Territory_ID = %s
        """
        with conn.cursor() as cursor:
            cursor.execute(check_orgs_sql, (territory_id,))
            org_impact = cursor.fetchone()
        
        # Check cascade impact - Major incidents at this territory
        check_incidents_sql = """
        SELECT COUNT(*) as count 
        FROM Major_Incident 
        WHERE Territory_ID = %s
        """
        with conn.cursor() as cursor:
            cursor.execute(check_incidents_sql, (territory_id,))
            incident_impact = cursor.fetchone()
        
        # Check cascade impact - Intel reports about this territory
        check_intel_sql = """
        SELECT COUNT(*) as count 
        FROM Intel_Report 
        WHERE Subject_Territory_ID = %s
        """
        with conn.cursor() as cursor:
            cursor.execute(check_intel_sql, (territory_id,))
            intel_impact = cursor.fetchone()
        
        # Display impact warning
        print(f"\n{'='*70}")
        print("CASCADE IMPACT ANALYSIS:")
        print(f"{'='*70}")
        
        has_impact = False
        
        if people_impact['count'] > 0:
            has_impact = True
            print(f"  - {people_impact['count']} Person(s) have this as home territory")
            print(f"    (Home_Territory_ID will be set to NULL)")
            if people_impact['names']:
                names_list = people_impact['names'].split(', ')[:5]
                print(f"    Examples: {', '.join(names_list)}{'...' if people_impact['count'] > 5 else ''}")
        
        if org_impact['count'] > 0:
            has_impact = True
            print(f"  - {org_impact['count']} Organization control record(s) will be DELETED")
            if org_impact['orgs']:
                print(f"    Organizations: {org_impact['orgs']}")
        
        if incident_impact['count'] > 0:
            has_impact = True
            print(f"  - {incident_impact['count']} Major Incident record(s) will be DELETED")
        
        if intel_impact['count'] > 0:
            has_impact = True
            print(f"  - {intel_impact['count']} Intel Report(s) will have territory reference removed")
        
        if not has_impact:
            print("  - No dependent records found. Safe to delete.")
        
        print(f"{'='*70}")
        
        # Confirmation prompt
        print(f"\nAre you sure you want to DELETE '{t_name}'?")
        confirmation = input("Type 'YES' (all caps) to confirm: ").strip()
        
        if confirmation != "YES":
            print("[Cancelled] Deletion aborted. No changes made.")
            return
        
        # DELETE operation using parameterized query
        sql = "DELETE FROM Territory WHERE Name = %s"
        
        with conn.cursor() as cursor:
            cursor.execute(sql, (t_name,))
            conn.commit()  # Commit the deletion
            print(f"\n[Success] Territory '{t_name}' has been permanently erased from the database.")
            if has_impact:
                print("[Info] All related records have been updated according to CASCADE rules.")
                
    except pymysql.Error as e:
        conn.rollback()  # Rollback if deletion fails
        print(f"[Error] Database error: {e}")

# --- MAIN CLI LOOP ---

def main_cli(conn):
    while True:
        print("\n" + "="*10 + " CELESTIAL BALANCE LEDGER (ONE PIECE DB) " + "="*10)
        print("1. View High Bounty Pirates")
        print("2. Search Person Database")
        print("3. List Devil Fruit Users")
        print("4. Filter Marines by Rank")
        print("5. View Organization Territories")
        print("6. Organization Power Rankings")
        print("7. Bounty Evolution Timeline")
        print("8. Strongest Pirate Crews Ranking")
        print("-" * 30)
        print("9. File Intel Report (INSERT)")
        print("10. Update Person Status (UPDATE)")
        print("11. Erase Territory (DELETE)")
        print("-" * 30)
        print("q. Quit")
        
        choice = input("\nEnter Directive: ").strip().lower()
        
        if choice == '1': read_all_pirates(conn)
        elif choice == '2': search_person_by_name(conn)
        elif choice == '3': find_devil_fruit_users(conn)
        elif choice == '4': list_marines_by_rank(conn)
        elif choice == '5': get_organization_territories(conn)
        elif choice == '6': get_organization_statistics(conn)
        elif choice == '7': get_bounty_evolution(conn)
        elif choice == '8': get_strongest_crews(conn)
        elif choice == '9': add_new_intel_report(conn)
        elif choice == '10': update_person_status(conn)
        elif choice == '11': delete_territory(conn)
        elif choice == 'q':
            print("Closing connection. Goodbye.")
            break
        else:
            print("Invalid directive. Please try again.")

if __name__ == "__main__":
    print("### AUTHENTICATION REQUIRED ###")
    # For local testing, you can hardcode these if you want, but input is safer
    user = input("Username: ").strip()
    password = getpass.getpass("Password: ")
    
    db_conn = get_db_connection(user, password)
    
    if db_conn:
        try:
            main_cli(db_conn)
        finally:
            db_conn.close()