-- 1. Disable Foreign Key Checks temporarily for bulk insertion
SET FOREIGN_KEY_CHECKS = 0;
-- 2. Populate Territory (Base Locations)
-- East Blue
INSERT INTO Territory (
        Territory_ID,
        Name,
        Sea_Name,
        Political_Status,
        Latitude,
        Longitude
    )
VALUES (
        1,
        'Dawn Island',
        'East Blue',
        'Affiliated',
        10.5000,
        20.3000
    ),
    (
        2,
        'Shimotsuki Village',
        'East Blue',
        'Affiliated',
        11.2000,
        21.1000
    ),
    (
        3,
        'Shells Town',
        'East Blue',
        'Affiliated',
        12.1000,
        22.5000
    ),
    (
        4,
        'Orange Town',
        'East Blue',
        'Independent',
        13.4000,
        23.7000
    ),
    (
        5,
        'Syrup Village',
        'East Blue',
        'Affiliated',
        14.2000,
        24.9000
    ),
    (
        6,
        'Baratie',
        'East Blue',
        'Independent',
        15.1000,
        25.8000
    ),
    (
        7,
        'Cocoyasi Village',
        'East Blue',
        'Independent',
        16.3000,
        26.4000
    ),
    (
        8,
        'Loguetown',
        'East Blue',
        'Affiliated',
        17.8000,
        27.2000
    ),
    -- Paradise (First Half of Grand Line)
    (
        9,
        'Reverse Mountain',
        'Grand Line',
        'Lawless',
        0.0000,
        0.0000
    ),
    (
        10,
        'Whisky Peak',
        'Grand Line',
        'Lawless',
        5.5000,
        32.1000
    ),
    (
        11,
        'Little Garden',
        'Grand Line',
        'Lawless',
        6.2000,
        33.4000
    ),
    (
        12,
        'Drum Island',
        'Grand Line',
        'Independent',
        7.8000,
        34.9000
    ),
    (
        13,
        'Alabasta Kingdom',
        'Grand Line',
        'Affiliated',
        8.9000,
        36.2000
    ),
    (
        14,
        'Jaya',
        'Grand Line',
        'Lawless',
        9.5000,
        37.8000
    ),
    (
        15,
        'Skypiea',
        'Grand Line',
        'Independent',
        10.0000,
        38.5000
    ),
    (
        16,
        'Long Ring Long Land',
        'Grand Line',
        'Lawless',
        11.3000,
        39.7000
    ),
    (
        17,
        'Water 7',
        'Grand Line',
        'Independent',
        12.8000,
        41.2000
    ),
    (
        18,
        'Enies Lobby',
        'Grand Line',
        'Affiliated',
        13.2000,
        42.1000
    ),
    (
        19,
        'Thriller Bark',
        'Grand Line',
        'Lawless',
        14.5000,
        43.8000
    ),
    (
        20,
        'Sabaody Archipelago',
        'Grand Line',
        'Lawless',
        15.9000,
        45.2000
    ),
    (
        21,
        'Amazon Lily',
        'Grand Line',
        'Independent',
        16.7000,
        46.8000
    ),
    (
        22,
        'Impel Down',
        'Grand Line',
        'Affiliated',
        17.3000,
        47.5000
    ),
    (
        23,
        'Marineford',
        'Grand Line',
        'Affiliated',
        34.2908,
        132.3211
    ),
    -- New World (Second Half of Grand Line)
    (
        24,
        'Fishman Island',
        'New World',
        'Independent',
        20.1000,
        50.3000
    ),
    (
        25,
        'Punk Hazard',
        'New World',
        'Lawless',
        21.8000,
        52.7000
    ),
    (
        26,
        'Dressrosa',
        'New World',
        'Affiliated',
        23.4000,
        54.9000
    ),
    (
        27,
        'Zou',
        'New World',
        'Independent',
        25.6000,
        57.2000
    ),
    (
        28,
        'Whole Cake Island',
        'New World',
        'Independent',
        27.9000,
        60.4000
    ),
    (
        29,
        'Wano Kuni',
        'New World',
        'Independent',
        35.6895,
        139.6917
    ),
    (
        30,
        'Egghead Island',
        'New World',
        'Affiliated',
        25.0000,
        71.0000
    ),
    -- Special Locations
    (
        31,
        'Mary Geoise',
        'Grand Line',
        'Affiliated',
        40.7128,
        74.0060
    ),
    (
        32,
        'Kamabakka Queendom',
        'Grand Line',
        'Independent',
        12.4000,
        15.2000
    ),
    (
        33,
        'Baltigo',
        'Grand Line',
        'Independent',
        18.9000,
        48.3000
    ),
    (
        34,
        'Lulusia Kingdom',
        'Grand Line',
        'Nonexistent',
        0.0000,
        0.0000
    ),
    (
        35,
        'Elbaf',
        'New World',
        'Independent',
        30.5000,
        65.8000
    ),
    (
        36,
        'Hachinosu',
        'New World',
        'Lawless',
        28.3000,
        61.9000
    );
-- 3. Populate Threat_Level (Domain Entity)
INSERT INTO Threat_Level (Level, Threat_Description)
VALUES (1, 'Low: Local policing matter.'),
    (
        2,
        'Medium: Regional threat, requires Vice Admiral.'
    ),
    (
        3,
        'High: Warlord level, requires Admiral consideration.'
    ),
    (4, 'Calamity: Emperor Commander level.'),
    (
        5,
        'Extinction: Emperor/Ancient Weapon level threat to world stability.'
    );
-- 3b. Populate Historical_Event
INSERT INTO Historical_Event (Event_Name, Event_Date, Event_Description)
VALUES (
        'Battle of Marineford',
        '2010-05-12',
        'The great war between the Marines and Whitebeard Pirates to save Portgas D. Ace'
    ),
    (
        'Fall of Arlong Park',
        '2022-07-20',
        'Straw Hat Luffy defeated Arlong and liberated Cocoyasi Village'
    ),
    (
        'Alabasta Rebellion End',
        '2023-02-18',
        'Defeat of Crocodile and end of the civil war in Alabasta'
    ),
    (
        'Enies Lobby Incident',
        '2023-07-12',
        'Straw Hats declared war on World Government to save Nico Robin'
    ),
    (
        'Summit War',
        '2010-05-12',
        'Major battle at Marineford resulting in Whitebeard death and Ace execution'
    ),
    (
        'Dressrosa Liberation',
        '2023-06-15',
        'Doflamingo defeated and Dressrosa freed from his tyranny'
    ),
    (
        'Whole Cake Island Escape',
        '2024-03-20',
        'Straw Hats escaped Big Mom territory after confrontation'
    ),
    (
        'Wano Liberation',
        '2024-08-15',
        'Alliance defeated Kaido and Big Mom, Wano Country liberated'
    ),
    (
        'God Valley Incident',
        '1984-01-01',
        'Mysterious battle involving Rocks Pirates, Roger, and Garp'
    ),
    (
        'Ohara Incident',
        '1992-06-10',
        'Destruction of Ohara by Buster Call for researching Poneglyphs'
    ),
    (
        'Fishman Island Arc',
        '2024-01-10',
        'Straw Hats saved Fishman Island from Hody Jones'
    ),
    (
        'Punk Hazard Incident',
        '2024-02-05',
        'Alliance formed between Law and Luffy, Caesar Clown captured'
    ),
    (
        'Lulusia Erasure',
        '2024-03-01',
        'Lulusia Kingdom completely erased by unknown weapon'
    ),
    (
        'Egghead Incident',
        '2024-09-10',
        'Confrontation at Egghead Island involving Dr. Vegapunk'
    ),
    (
        'Reverie Incident',
        '2024-02-25',
        'Major incident at Reverie involving Sabo and Celestial Dragons'
    );
-- 4. Populate Person (The Superclass)
INSERT INTO Person (
        Person_ID,
        FirstName,
        LastName,
        D_Initial_Flag,
        Date_of_Birth,
        Status,
        Is_Awakened,
        Home_Territory_ID
    )
VALUES -- Straw Hat Pirates
    (
        1,
        'Monkey',
        'Luffy',
        TRUE,
        '2006-05-05',
        'Active',
        TRUE,
        1
    ),
    (
        2,
        'Roronoa',
        'Zoro',
        FALSE,
        '2004-11-11',
        'Active',
        FALSE,
        2
    ),
    (
        3,
        'Nami',
        NULL,
        FALSE,
        '2005-07-03',
        'Active',
        FALSE,
        7
    ),
    (
        4,
        'Usopp',
        NULL,
        FALSE,
        '2005-04-01',
        'Active',
        FALSE,
        5
    ),
    (
        5,
        'Sanji',
        NULL,
        FALSE,
        '2004-03-02',
        'Active',
        FALSE,
        6
    ),
    (
        6,
        'Tony Tony',
        'Chopper',
        FALSE,
        '2014-12-24',
        'Active',
        FALSE,
        12
    ),
    (
        7,
        'Nico',
        'Robin',
        TRUE,
        '1996-02-06',
        'Active',
        TRUE,
        13
    ),
    (
        8,
        'Franky',
        NULL,
        FALSE,
        '1992-03-09',
        'Active',
        FALSE,
        17
    ),
    (
        9,
        'Brook',
        NULL,
        FALSE,
        '1952-04-03',
        'Active',
        FALSE,
        19
    ),
    (
        10,
        'Jinbe',
        NULL,
        FALSE,
        '1978-04-02',
        'Active',
        FALSE,
        24
    ),
    -- Yonko (Emperors)
    (
        11,
        'Kaido',
        NULL,
        FALSE,
        '1965-05-01',
        'Incapacitated',
        TRUE,
        29
    ),
    (
        12,
        'Charlotte',
        'Linlin',
        FALSE,
        '1958-02-15',
        'Incapacitated',
        TRUE,
        28
    ),
    (
        13,
        'Marshall',
        'Teach',
        TRUE,
        '1980-08-03',
        'Active',
        TRUE,
        36
    ),
    (
        14,
        'Shanks',
        NULL,
        TRUE,
        '1981-03-09',
        'Active',
        FALSE,
        1
    ),
    (
        15,
        'Edward',
        'Newgate',
        TRUE,
        '1944-04-06',
        'Deceased',
        TRUE,
        23
    ),
    -- Marines - Top Brass
    (
        16,
        'Sakazuki',
        NULL,
        FALSE,
        '1968-08-16',
        'Active',
        TRUE,
        23
    ),
    (
        17,
        'Borsalino',
        NULL,
        FALSE,
        '1970-11-23',
        'Active',
        TRUE,
        23
    ),
    (
        18,
        'Issho',
        NULL,
        FALSE,
        '1975-08-10',
        'Active',
        FALSE,
        23
    ),
    (
        19,
        'Aramaki',
        NULL,
        FALSE,
        '1976-12-15',
        'Active',
        TRUE,
        23
    ),
    (
        20,
        'Monkey',
        'Garp',
        TRUE,
        '1958-05-02',
        'Active',
        FALSE,
        23
    ),
    (
        21,
        'Sengoku',
        NULL,
        FALSE,
        '1950-03-25',
        'Active',
        TRUE,
        23
    ),
    (
        22,
        'Tsuru',
        NULL,
        FALSE,
        '1952-11-03',
        'Active',
        FALSE,
        23
    ),
    (
        23,
        'Smoker',
        NULL,
        FALSE,
        '1987-03-14',
        'Active',
        FALSE,
        8
    ),
    (
        24,
        'Tashigi',
        NULL,
        FALSE,
        '1997-10-06',
        'Active',
        FALSE,
        8
    ),
    (
        25,
        'Koby',
        NULL,
        FALSE,
        '2007-05-13',
        'Active',
        FALSE,
        3
    ),
    -- CP0/World Government
    (
        26,
        'Rob',
        'Lucci',
        FALSE,
        '1990-06-02',
        'Active',
        TRUE,
        31
    ),
    (
        27,
        'Kaku',
        NULL,
        FALSE,
        '1991-08-07',
        'Active',
        TRUE,
        31
    ),
    (
        28,
        'Spandam',
        NULL,
        FALSE,
        '1980-03-11',
        'Active',
        FALSE,
        18
    ),
    (
        29,
        'Imu',
        NULL,
        FALSE,
        '1000-01-01',
        'Active',
        FALSE,
        31
    ),
    -- Revolutionary Army
    (
        30,
        'Monkey',
        'Dragon',
        TRUE,
        '1968-10-05',
        'Active',
        FALSE,
        33
    ),
    (
        31,
        'Sabo',
        NULL,
        TRUE,
        '2002-03-20',
        'Active',
        TRUE,
        33
    ),
    (
        32,
        'Emporio',
        'Ivankov',
        FALSE,
        '1975-05-05',
        'Active',
        FALSE,
        32
    ),
    (
        33,
        'Bartholomew',
        'Kuma',
        FALSE,
        '1975-02-09',
        'Incapacitated',
        TRUE,
        21
    ),
    -- Warlords
    (
        34,
        'Dracule',
        'Mihawk',
        FALSE,
        '1983-03-09',
        'Active',
        FALSE,
        20
    ),
    (
        35,
        'Boa',
        'Hancock',
        FALSE,
        '1995-09-02',
        'Active',
        FALSE,
        21
    ),
    (
        36,
        'Crocodile',
        NULL,
        FALSE,
        '1978-09-05',
        'Active',
        TRUE,
        13
    ),
    (
        37,
        'Doflamingo',
        NULL,
        TRUE,
        '1983-10-23',
        'Incapacitated',
        TRUE,
        26
    ),
    (
        38,
        'Gecko',
        'Moria',
        FALSE,
        '1984-09-06',
        'Active',
        FALSE,
        19
    ),
    (
        39,
        'Trafalgar',
        'Law',
        TRUE,
        '1999-10-06',
        'Active',
        TRUE,
        25
    ),
    (
        40,
        'Buggy',
        NULL,
        FALSE,
        '1985-08-08',
        'Active',
        FALSE,
        4
    ),
    -- Other Major Pirates
    (
        41,
        'Portgas',
        'Ace',
        TRUE,
        '2003-01-01',
        'Deceased',
        FALSE,
        1
    ),
    (
        42,
        'Eustass',
        'Kid',
        FALSE,
        '2001-01-10',
        'Active',
        TRUE,
        20
    ),
    (
        43,
        'Basil',
        'Hawkins',
        FALSE,
        '1999-09-09',
        'Active',
        FALSE,
        20
    ),
    (
        44,
        'X',
        'Drake',
        TRUE,
        '1990-10-24',
        'Active',
        FALSE,
        20
    ),
    (
        45,
        'Jewelry',
        'Bonney',
        FALSE,
        '2000-09-01',
        'Active',
        FALSE,
        20
    ),
    (
        46,
        'Capone',
        'Bege',
        FALSE,
        '1990-01-17',
        'Active',
        FALSE,
        20
    ),
    -- Yonko Commanders
    (
        47,
        'King',
        NULL,
        FALSE,
        '1988-12-01',
        'Incapacitated',
        FALSE,
        29
    ),
    (
        48,
        'Queen',
        NULL,
        FALSE,
        '1985-07-13',
        'Incapacitated',
        FALSE,
        29
    ),
    (
        49,
        'Jack',
        NULL,
        FALSE,
        '1992-09-28',
        'Incapacitated',
        FALSE,
        29
    ),
    (
        50,
        'Charlotte',
        'Katakuri',
        FALSE,
        '1980-11-25',
        'Active',
        TRUE,
        28
    ),
    (
        51,
        'Charlotte',
        'Smoothie',
        FALSE,
        '1992-10-12',
        'Active',
        FALSE,
        28
    ),
    (
        52,
        'Charlotte',
        'Cracker',
        FALSE,
        '1990-02-28',
        'Active',
        FALSE,
        28
    ),
    -- Key Arc Characters
    (
        53,
        'Vivi',
        NULL,
        TRUE,
        '2003-02-02',
        'Active',
        FALSE,
        13
    ),
    (
        54,
        'Rebecca',
        NULL,
        FALSE,
        '2008-03-26',
        'Active',
        FALSE,
        26
    ),
    (
        55,
        'Kyros',
        NULL,
        FALSE,
        '1980-02-14',
        'Active',
        FALSE,
        26
    ),
    (
        56,
        'Kozuki',
        'Momonosuke',
        FALSE,
        '2014-11-03',
        'Active',
        FALSE,
        29
    ),
    (
        57,
        'Kozuki',
        'Oden',
        TRUE,
        '1978-02-26',
        'Deceased',
        FALSE,
        29
    ),
    (
        58,
        'Yamato',
        NULL,
        FALSE,
        '2002-11-03',
        'Active',
        FALSE,
        29
    ),
    (
        59,
        'Dr',
        'Vegapunk',
        FALSE,
        '1960-03-09',
        'Active',
        FALSE,
        30
    ),
    (
        60,
        'Sentomaru',
        NULL,
        FALSE,
        '1995-03-01',
        'Active',
        FALSE,
        30
    );
-- 5. Populate Person_Haki (Multivalued)
INSERT INTO Person_Haki (Person_ID, Haki_Type)
VALUES -- Straw Hats
    (1, 'Conquerors'),
    (1, 'Armament'),
    (1, 'Observation'),
    (2, 'Conquerors'),
    (2, 'Armament'),
    (2, 'Observation'),
    (3, 'Observation'),
    (4, 'Observation'),
    (5, 'Armament'),
    (5, 'Observation'),
    (7, 'Armament'),
    (7, 'Observation'),
    (8, 'Armament'),
    (9, 'Observation'),
    (10, 'Armament'),
    (10, 'Observation'),
    -- Yonko
    (11, 'Conquerors'),
    (11, 'Armament'),
    (11, 'Observation'),
    (12, 'Conquerors'),
    (12, 'Armament'),
    (12, 'Observation'),
    (13, 'Armament'),
    (13, 'Observation'),
    (14, 'Conquerors'),
    (14, 'Armament'),
    (14, 'Observation'),
    (15, 'Conquerors'),
    (15, 'Armament'),
    (15, 'Observation'),
    -- Marines
    (16, 'Armament'),
    (16, 'Observation'),
    (17, 'Armament'),
    (17, 'Observation'),
    (18, 'Armament'),
    (18, 'Observation'),
    (19, 'Observation'),
    (20, 'Armament'),
    (20, 'Observation'),
    (21, 'Conquerors'),
    (21, 'Armament'),
    (21, 'Observation'),
    (22, 'Armament'),
    (22, 'Observation'),
    (23, 'Armament'),
    (23, 'Observation'),
    (25, 'Armament'),
    (25, 'Observation'),
    -- CP0
    (26, 'Armament'),
    (26, 'Observation'),
    (27, 'Armament'),
    (27, 'Observation'),
    -- Revolutionary Army
    (30, 'Conquerors'),
    (30, 'Armament'),
    (30, 'Observation'),
    (31, 'Conquerors'),
    (31, 'Armament'),
    (31, 'Observation'),
    (32, 'Armament'),
    (32, 'Observation'),
    (33, 'Armament'),
    (33, 'Observation'),
    -- Warlords
    (34, 'Observation'),
    (35, 'Conquerors'),
    (35, 'Armament'),
    (35, 'Observation'),
    (36, 'Armament'),
    (36, 'Observation'),
    (37, 'Conquerors'),
    (37, 'Armament'),
    (37, 'Observation'),
    (39, 'Armament'),
    (39, 'Observation'),
    -- Other Pirates
    (41, 'Conquerors'),
    (41, 'Armament'),
    (41, 'Observation'),
    (42, 'Conquerors'),
    (42, 'Armament'),
    (42, 'Observation'),
    (43, 'Armament'),
    (43, 'Observation'),
    (44, 'Armament'),
    (44, 'Observation'),
    -- Commanders
    (47, 'Armament'),
    (47, 'Observation'),
    (48, 'Armament'),
    (48, 'Observation'),
    (49, 'Armament'),
    (50, 'Conquerors'),
    (50, 'Armament'),
    (50, 'Observation'),
    (51, 'Armament'),
    (51, 'Observation'),
    (52, 'Armament'),
    -- Arc Characters
    (55, 'Armament'),
    (55, 'Observation'),
    (57, 'Conquerors'),
    (57, 'Armament'),
    (57, 'Observation'),
    (58, 'Conquerors'),
    (58, 'Armament'),
    (58, 'Observation');
-- 6. Populate Subclasses (1:1 Relationships)
-- Pirates
INSERT INTO Pirate (Person_ID, Epithet, Crew_Role)
VALUES (1, 'Straw Hat', 'Captain'),
    (2, 'Pirate Hunter', 'Combatant'),
    (3, 'Cat Burglar', 'Navigator'),
    (4, 'God', 'Sniper'),
    (5, 'Black Leg', 'Cook'),
    (6, 'Cotton Candy Lover', 'Doctor'),
    (7, 'Devil Child', 'Archaeologist'),
    (8, 'Cyborg', 'Shipwright'),
    (9, 'Soul King', 'Musician'),
    (10, 'Knight of the Sea', 'Helmsman'),
    (11, 'King of the Beasts', 'Governor-General'),
    (12, 'Big Mom', 'Captain'),
    (13, 'Blackbeard', 'Admiral'),
    (14, 'Red Hair', 'Captain'),
    (15, 'Whitebeard', 'Captain'),
    (34, 'Hawk Eyes', 'Swordsman'),
    (35, 'Pirate Empress', 'Captain'),
    (36, 'Sir Crocodile', 'Former Warlord'),
    (37, 'Heavenly Demon', 'Joker'),
    (38, 'Gecko', 'Captain'),
    (39, 'Surgeon of Death', 'Captain'),
    (40, 'The Clown', 'Captain'),
    (41, 'Fire Fist', 'Commander'),
    (42, 'Captain', 'Captain'),
    (43, 'Magician', 'Captain'),
    (44, 'Red Flag', 'Captain'),
    (45, 'Big Eater', 'Captain'),
    (46, 'Gang', 'Captain'),
    (47, 'The Wildfire', 'All-Star'),
    (48, 'The Plague', 'All-Star'),
    (49, 'The Drought', 'All-Star'),
    (50, 'Katakuri', 'Sweet Commander'),
    (51, 'Smoothie', 'Sweet Commander'),
    (52, 'Cracker', 'Sweet Commander'),
    (56, 'Shogun', 'Leader'),
    (57, 'Oden', 'Daimyo'),
    (58, 'Oni Princess', 'Independent');
-- Marines
INSERT INTO Marine (
        Person_ID,
        Rank_Title,
        Justice_Type,
        Supervisor_ID
    )
VALUES (16, 'Fleet Admiral', 'Absolute Justice', NULL),
    (17, 'Admiral', 'Unclear Justice', 16),
    (18, 'Admiral', 'Humane Justice', 16),
    (19, 'Admiral', 'Absolute Justice', 16),
    (20, 'Vice Admiral', 'Merciful Justice', 16),
    (
        21,
        'Inspector General',
        'Justice Reigns Supreme',
        16
    ),
    (22, 'Vice Admiral', 'Tactical Justice', 16),
    (23, 'Vice Admiral', 'Justice', 16),
    (24, 'Captain', 'Justice', 23),
    (25, 'Captain', 'Heroic Justice', 20),
    (28, 'Chief', 'Government Justice', NULL),
    (60, 'Captain', 'Protection', 17);
-- CP0/World Government Agents (using Marine table for simplicity)
INSERT INTO Marine (
        Person_ID,
        Rank_Title,
        Justice_Type,
        Supervisor_ID
    )
VALUES (26, 'CP0 Agent', 'Dark Justice', NULL),
    (27, 'CP0 Agent', 'Dark Justice', 26);
-- Revolutionaries
INSERT INTO Revolutionary (Person_ID)
VALUES (30),
    (31),
    (32),
    (33);
-- Celestial Dragons
INSERT INTO Celestial_Dragon (Person_ID)
VALUES (29);
-- Kingdom Rulers/Civilians (using appropriate subclass or none)
-- Note: Characters like Vivi, Rebecca, Momonosuke don't fit subclasses perfectly,
-- so they're just in Person table
-- 7. Populate Organization
INSERT INTO Organization (Org_ID, Org_Name, Org_Type, Leader_ID)
VALUES -- Pirate Crews
    (1, 'Straw Hat Pirates', 'Pirate Crew', 1),
    (2, 'Beast Pirates', 'Pirate Crew', 11),
    (3, 'Big Mom Pirates', 'Pirate Crew', 12),
    (4, 'Blackbeard Pirates', 'Pirate Crew', 13),
    (5, 'Red Hair Pirates', 'Pirate Crew', 14),
    (6, 'Whitebeard Pirates', 'Pirate Crew', 15),
    (7, 'Heart Pirates', 'Pirate Crew', 39),
    (8, 'Kid Pirates', 'Pirate Crew', 42),
    (9, 'Hawkins Pirates', 'Pirate Crew', 43),
    (10, 'Drake Pirates', 'Pirate Crew', 44),
    (11, 'Buggy Pirates', 'Pirate Crew', 40),
    (12, 'Thriller Bark Pirates', 'Pirate Crew', 38),
    (13, 'Donquixote Pirates', 'Pirate Crew', 37),
    (14, 'Baroque Works', 'Pirate Crew', 36),
    -- Marine/Government
    (15, 'Marine Headquarters', 'Marine Division', 16),
    (16, 'World Government', 'Kingdom', 29),
    (17, 'CP0', 'Marine Division', 26),
    -- Revolutionary Army
    (
        18,
        'Revolutionary Army',
        'Revolutionary Army',
        30
    ),
    -- Kingdoms
    (19, 'Alabasta Kingdom', 'Kingdom', 53),
    (20, 'Drum Kingdom', 'Kingdom', 6),
    (21, 'Dressrosa Kingdom', 'Kingdom', 54),
    (22, 'Wano Kingdom', 'Kingdom', 56),
    (23, 'Amazon Lily', 'Kingdom', 35),
    (24, 'Fishman Island', 'Kingdom', 10);
-- 8. Populate Devil_Fruit
INSERT INTO Devil_Fruit (
        Fruit_ID,
        Official_Name,
        True_Name,
        Type,
        Description,
        Current_User_ID
    )
VALUES -- Straw Hats
    (
        'ZN-001',
        'Gomu Gomu no Mi',
        'Hito Hito no Mi, Model: Nika',
        'Mythical Zoan',
        'Grants rubber body and liberation powers',
        1
    ),
    (
        'PM-001',
        'Hana Hana no Mi',
        NULL,
        'Paramecia',
        'Allows user to sprout body parts anywhere',
        7
    ),
    (
        'ZN-002',
        'Hito Hito no Mi',
        NULL,
        'Zoan',
        'Allows reindeer to become human',
        6
    ),
    (
        'PM-002',
        'Yomi Yomi no Mi',
        NULL,
        'Paramecia',
        'Grants second life after death',
        9
    ),
    -- Yonko
    (
        'ZN-003',
        'Uo Uo no Mi, Model: Seiryu',
        NULL,
        'Mythical Zoan',
        'Azure Dragon transformation',
        11
    ),
    (
        'PM-003',
        'Soru Soru no Mi',
        NULL,
        'Paramecia',
        'Manipulates souls and lifespan',
        12
    ),
    (
        'LG-001',
        'Yami Yami no Mi',
        NULL,
        'Logia',
        'Controls darkness and nullifies powers',
        13
    ),
    (
        'ZN-004',
        'Gura Gura no Mi',
        NULL,
        'Paramecia',
        'Creates earthquakes and shockwaves',
        NULL
    ),
    -- Marines
    (
        'LG-002',
        'Magu Magu no Mi',
        NULL,
        'Logia',
        'Controls and becomes magma',
        16
    ),
    (
        'LG-003',
        'Pika Pika no Mi',
        NULL,
        'Logia',
        'Controls and becomes light',
        17
    ),
    (
        'PM-004',
        'Zushi Zushi no Mi',
        NULL,
        'Paramecia',
        'Manipulates gravity',
        18
    ),
    (
        'LG-004',
        'Mori Mori no Mi',
        NULL,
        'Logia',
        'Controls and creates plant life',
        19
    ),
    (
        'PM-005',
        'Gasu Gasu no Mi',
        NULL,
        'Paramecia',
        'Creates and controls gas',
        59
    ),
    -- CP0
    (
        'ZN-005',
        'Neko Neko no Mi, Model: Leopard',
        NULL,
        'Zoan',
        'Leopard transformation',
        26
    ),
    (
        'ZN-006',
        'Ushi Ushi no Mi, Model: Giraffe',
        NULL,
        'Zoan',
        'Giraffe transformation',
        27
    ),
    -- Revolutionary Army
    (
        'PM-006',
        'Horu Horu no Mi',
        NULL,
        'Paramecia',
        'Controls hormones',
        32
    ),
    (
        'PM-007',
        'Nikyu Nikyu no Mi',
        NULL,
        'Paramecia',
        'Repels anything with paw pads',
        33
    ),
    (
        'PM-008',
        'Mera Mera no Mi',
        NULL,
        'Logia',
        'Controls and becomes fire',
        31
    ),
    -- Warlords
    (
        'PM-009',
        'Suna Suna no Mi',
        NULL,
        'Logia',
        'Controls and becomes sand',
        36
    ),
    (
        'PM-010',
        'Ito Ito no Mi',
        NULL,
        'Paramecia',
        'Creates and controls strings',
        37
    ),
    (
        'PM-011',
        'Kage Kage no Mi',
        NULL,
        'Paramecia',
        'Controls shadows',
        38
    ),
    (
        'PM-012',
        'Ope Ope no Mi',
        NULL,
        'Paramecia',
        'Creates operating room sphere',
        39
    ),
    (
        'PM-013',
        'Bara Bara no Mi',
        NULL,
        'Paramecia',
        'Splits body into pieces',
        40
    ),
    (
        'PM-014',
        'Mero Mero no Mi',
        NULL,
        'Paramecia',
        'Petrifies those attracted to user',
        35
    ),
    -- Other Pirates
    (
        'PM-015',
        'Jiki Jiki no Mi',
        NULL,
        'Paramecia',
        'Controls magnetism',
        42
    ),
    (
        'PM-016',
        'Wara Wara no Mi',
        NULL,
        'Paramecia',
        'Creates and controls straw',
        43
    ),
    (
        'AZ-001',
        'Ryu Ryu no Mi, Model: Allosaurus',
        NULL,
        'Ancient Zoan',
        'Allosaurus transformation',
        44
    ),
    (
        'PM-017',
        'Toshi Toshi no Mi',
        NULL,
        'Paramecia',
        'Manipulates ages',
        45
    ),
    (
        'PM-018',
        'Shiro Shiro no Mi',
        NULL,
        'Paramecia',
        'Become and control a castle',
        46
    ),
    -- Yonko Commanders
    (
        'AZ-002',
        'Ryu Ryu no Mi, Model: Pteranodon',
        NULL,
        'Ancient Zoan',
        'Pteranodon transformation',
        47
    ),
    (
        'AZ-003',
        'Ryu Ryu no Mi, Model: Brachiosaurus',
        NULL,
        'Ancient Zoan',
        'Brachiosaurus transformation',
        48
    ),
    (
        'AZ-004',
        'Zou Zou no Mi, Model: Mammoth',
        NULL,
        'Ancient Zoan',
        'Mammoth transformation',
        49
    ),
    (
        'PM-019',
        'Mochi Mochi no Mi',
        NULL,
        'Paramecia',
        'Creates and controls mochi',
        50
    ),
    (
        'PM-020',
        'Inu Inu no Mi, Model: Okuchi no Makami',
        NULL,
        'Mythical Zoan',
        'Divine Wolf transformation',
        58
    );
-- 9. Populate Sword
INSERT INTO Sword (
        Sword_ID,
        Name,
        Grade,
        Blade_Status,
        Current_Wielder_ID
    )
VALUES -- Zoro's Swords
    (1, 'Wado Ichimonji', 'Great Grade', 'Normal', 2),
    (2, 'Enma', 'Great Grade', 'Normal', 2),
    (3, 'Sandai Kitetsu', 'Grade Sword', 'Cursed', 2),
    -- Mihawk's Sword
    (4, 'Yoru', 'Supreme Grade', 'Black Blade', 34),
    -- Famous Swords
    (5, 'Shusui', 'Great Grade', 'Black Blade', NULL),
    (
        6,
        'Ame no Habakiri',
        'Great Grade',
        'Normal',
        56
    ),
    (
        7,
        'Shodai Kitetsu',
        'Supreme Grade',
        'Cursed',
        NULL
    ),
    (
        8,
        'Nidai Kitetsu',
        'Great Grade',
        'Cursed',
        NULL
    ),
    (9, 'Ace', 'Supreme Grade', 'Normal', NULL),
    (
        10,
        'Murakumogiri',
        'Supreme Grade',
        'Normal',
        NULL
    ),
    (11, 'Gryphon', 'Supreme Grade', 'Normal', 14),
    (12, 'Napoleon', 'Ungraded', 'Normal', 12),
    (13, 'Durandal', 'Skillful Grade', 'Normal', 27),
    (14, 'Soul Solid', 'Ungraded', 'Normal', 9),
    (15, 'Kyros Sword', 'Grade Sword', 'Normal', 55);
-- 10. Populate Affiliation (Linking Person to Org)
INSERT INTO Affiliation (Person_ID, Org_ID, Role, Start_Date, End_Date)
VALUES -- Straw Hat Pirates
    (1, 1, 'Captain', '2022-01-01', NULL),
    (2, 1, 'Combatant', '2022-01-02', NULL),
    (3, 1, 'Navigator', '2022-07-15', NULL),
    (4, 1, 'Sniper', '2022-08-10', NULL),
    (5, 1, 'Cook', '2022-09-01', NULL),
    (6, 1, 'Doctor', '2023-02-20', NULL),
    (7, 1, 'Archaeologist', '2023-06-10', NULL),
    (8, 1, 'Shipwright', '2023-07-25', NULL),
    (9, 1, 'Musician', '2023-10-05', NULL),
    (10, 1, 'Helmsman', '2024-06-15', NULL),
    -- Beast Pirates
    (
        11,
        2,
        'Governor-General',
        '1990-01-01',
        '2024-08-15'
    ),
    (47, 2, 'All-Star', '2010-01-01', '2024-08-15'),
    (48, 2, 'All-Star', '2010-01-01', '2024-08-15'),
    (49, 2, 'All-Star', '2012-01-01', '2024-08-15'),
    -- Big Mom Pirates
    (12, 3, 'Captain', '1980-01-01', NULL),
    (50, 3, 'Sweet Commander', '2000-01-01', NULL),
    (51, 3, 'Sweet Commander', '2012-01-01', NULL),
    (52, 3, 'Sweet Commander', '2010-01-01', NULL),
    -- Blackbeard Pirates
    (13, 4, 'Admiral', '2010-01-01', NULL),
    -- Red Hair Pirates
    (14, 5, 'Captain', '1995-01-01', NULL),
    -- Whitebeard Pirates
    (15, 6, 'Captain', '1970-01-01', '2010-05-12'),
    (
        41,
        6,
        '2nd Division Commander',
        '2005-01-01',
        '2010-05-12'
    ),
    -- Heart Pirates
    (39, 7, 'Captain', '2015-01-01', NULL),
    -- Kid Pirates
    (42, 8, 'Captain', '2019-01-01', NULL),
    -- Hawkins Pirates
    (43, 9, 'Captain', '2019-01-01', NULL),
    -- Drake Pirates (Former)
    (44, 10, 'Captain', '2018-01-01', '2021-01-01'),
    -- Buggy Pirates
    (40, 11, 'Captain', '2000-01-01', NULL),
    -- Thriller Bark Pirates
    (38, 12, 'Captain', '2005-01-01', NULL),
    -- Donquixote Pirates
    (37, 13, 'Captain', '2000-01-01', '2023-06-01'),
    -- Baroque Works
    (36, 14, 'President', '2015-01-01', '2023-02-15'),
    -- Marines
    (16, 15, 'Fleet Admiral', '2020-01-01', NULL),
    (17, 15, 'Admiral', '2015-01-01', NULL),
    (18, 15, 'Admiral', '2020-01-01', NULL),
    (19, 15, 'Admiral', '2020-01-01', NULL),
    (20, 15, 'Vice Admiral', '1990-01-01', NULL),
    (21, 15, 'Inspector General', '2020-01-01', NULL),
    (22, 15, 'Vice Admiral', '1995-01-01', NULL),
    (23, 15, 'Vice Admiral', '2015-01-01', NULL),
    (24, 15, 'Captain', '2020-01-01', NULL),
    (25, 15, 'Captain', '2023-01-01', NULL),
    (60, 15, 'Captain', '2022-01-01', NULL),
    -- World Government
    (29, 16, 'Sovereign', '1000-01-01', NULL),
    (28, 16, 'Chief', '2010-01-01', NULL),
    -- CP0
    (26, 17, 'Agent', '2015-01-01', NULL),
    (27, 17, 'Agent', '2015-01-01', NULL),
    -- Revolutionary Army
    (30, 18, 'Supreme Commander', '1995-01-01', NULL),
    (31, 18, 'Chief of Staff', '2020-01-01', NULL),
    (32, 18, 'Commander', '2000-01-01', NULL),
    (33, 18, 'Officer', '1998-01-01', '2022-01-01'),
    -- Kingdoms
    (53, 19, 'Princess', '2003-02-02', NULL),
    (54, 21, 'Princess', '2008-03-26', NULL),
    (55, 21, 'Commander', '2000-01-01', NULL),
    (56, 22, 'Shogun', '2024-08-15', NULL),
    (57, 22, 'Daimyo', '2000-01-01', '2020-01-01'),
    (58, 22, 'Guardian', '2020-01-01', NULL),
    (35, 23, 'Empress', '2010-01-01', NULL),
    (10, 24, 'Knight', '2000-01-01', NULL);
-- 11. Populate Controls (Org controls Territory)
INSERT INTO Controls (Org_ID, Territory_ID)
VALUES -- Pirate Crews controlling territories
    (2, 29),
    -- Beast Pirates controlled Wano
    (3, 28),
    -- Big Mom Pirates control Whole Cake Island
    (4, 36),
    -- Blackbeard Pirates control Hachinosu
    (13, 26),
    -- Donquixote Pirates controlled Dressrosa
    -- Marines controlling territories
    (15, 23),
    -- Marines control Marineford
    (15, 8),
    -- Marines control Loguetown
    (15, 3),
    -- Marines control Shells Town
    (15, 18),
    -- Marines control Enies Lobby
    (15, 22),
    -- Marines control Impel Down
    -- World Government
    (16, 31),
    -- WG controls Mary Geoise
    (16, 34),
    -- WG controlled Lulusia (before erasure)
    (16, 30),
    -- WG controls Egghead
    -- Kingdoms
    (19, 13),
    -- Alabasta Kingdom
    (20, 12),
    -- Drum Kingdom
    (21, 26),
    -- Dressrosa Kingdom (after liberation)
    (22, 29),
    -- Wano Kingdom (after liberation)
    (23, 21),
    -- Amazon Lily
    (24, 24);
-- Fishman Island
-- 12. Populate Bounty (Multiple bounties over time for progression)
INSERT INTO Bounty (Pirate_ID, Date_Issued, Amount)
VALUES -- Luffy's bounty progression
    (1, '2022-05-01', 30000000),
    (1, '2022-08-15', 100000000),
    (1, '2023-02-20', 300000000),
    (1, '2023-07-10', 400000000),
    (1, '2024-01-15', 500000000),
    (1, '2024-06-20', 1500000000),
    (1, '2024-08-20', 3000000000),
    -- Zoro's bounties
    (2, '2022-08-15', 60000000),
    (2, '2023-02-20', 120000000),
    (2, '2023-07-10', 320000000),
    (2, '2024-06-20', 1111000000),
    -- Nami's bounties
    (3, '2022-08-15', 16000000),
    (3, '2023-02-20', 66000000),
    (3, '2024-06-20', 366000000),
    -- Usopp's bounties
    (4, '2022-09-01', 30000000),
    (4, '2023-07-10', 200000000),
    (4, '2024-06-20', 500000000),
    -- Sanji's bounties
    (5, '2022-09-01', 77000000),
    (5, '2023-02-20', 177000000),
    (5, '2023-07-10', 330000000),
    (5, '2024-06-20', 1032000000),
    -- Chopper's bounties (joke bounties)
    (6, '2023-02-20', 50),
    (6, '2023-07-10', 100),
    (6, '2024-06-20', 1000),
    -- Robin's bounties
    (7, '2003-01-01', 79000000),
    (7, '2023-02-20', 130000000),
    (7, '2024-06-20', 930000000),
    -- Franky's bounties
    (8, '2023-07-10', 44000000),
    (8, '2024-06-20', 394000000),
    -- Brook's bounties
    (9, '2023-10-05', 33000000),
    (9, '2024-06-20', 383000000),
    -- Jinbe's bounties
    (10, '2010-01-01', 250000000),
    (10, '2020-01-01', 438000000),
    (10, '2024-06-20', 1100000000),
    -- Yonko bounties
    (11, '2020-01-01', 4611100000),
    (12, '2020-01-01', 4388000000),
    (13, '2020-01-01', 2247600000),
    (13, '2024-01-01', 3996000000),
    (14, '2024-01-01', 4048900000),
    (15, '2010-01-01', 5046000000),
    -- Warlords (former bounties)
    (34, '2000-01-01', 3590000000),
    (35, '2010-01-01', 1659000000),
    (36, '2023-02-15', 1965000000),
    (37, '2023-06-01', 3400000000),
    (38, '2008-01-01', 320000000),
    (39, '2022-01-01', 200000000),
    (39, '2023-07-15', 500000000),
    (39, '2024-08-20', 3000000000),
    (40, '2000-01-01', 15000000),
    (40, '2024-01-01', 3189000000),
    -- Other Supernovas
    (41, '2010-01-01', 550000000),
    (42, '2022-01-01', 315000000),
    (42, '2024-08-20', 3000000000),
    (43, '2022-01-01', 320000000),
    (44, '2022-01-01', 222000000),
    (45, '2022-01-01', 140000000),
    (45, '2024-01-01', 320000000),
    (46, '2022-01-01', 300000000),
    (46, '2024-01-01', 350000000),
    -- Commanders
    (47, '2020-01-01', 1390000000),
    (48, '2020-01-01', 1320000000),
    (49, '2020-01-01', 1000000000),
    (50, '2024-01-01', 1057000000),
    (51, '2024-01-01', 932000000),
    (52, '2024-01-01', 860000000);
-- 13. Populate Intel_Report
INSERT INTO Intel_Report (
        Filing_Agent_ID,
        Report_SNo,
        Timestamp,
        Report_Text,
        Subject_Person_ID,
        Subject_Territory_ID
    )
VALUES (
        26,
        101,
        '2024-01-15 10:30:00',
        'Target Straw Hat Luffy has awakened the Nika fruit. Immediate elimination recommended.',
        1,
        30
    ),
    (
        26,
        102,
        '2024-02-20 14:20:00',
        'Revolutionary Army movements detected near Kamabakka Queendom.',
        30,
        32
    ),
    (
        26,
        103,
        '2024-03-10 09:15:00',
        'Confirmed: Monkey D. Luffy defeated Kaido in Wano. Threat level upgraded.',
        1,
        29
    ),
    (
        26,
        104,
        '2024-04-05 16:45:00',
        'Big Mom last seen in Wano territory. Current status: Incapacitated.',
        12,
        29
    ),
    (
        27,
        201,
        '2024-05-12 11:00:00',
        'Trafalgar Law alliance with Straw Hats confirmed. Monitor closely.',
        39,
        29
    ),
    (
        27,
        202,
        '2024-06-18 13:30:00',
        'Eustass Kid showing increased activity in New World territories.',
        42,
        35
    ),
    (
        23,
        301,
        '2023-08-20 08:45:00',
        'Doflamingo has been successfully imprisoned in Impel Down Level 6.',
        37,
        22
    ),
    (
        23,
        302,
        '2023-09-15 15:20:00',
        'Former Warlord Crocodile spotted in New World. Allegiance unknown.',
        36,
        28
    ),
    (
        60,
        401,
        '2024-07-01 10:10:00',
        'Dr. Vegapunk research on Devil Fruits compromised. Security breach suspected.',
        59,
        30
    ),
    (
        60,
        402,
        '2024-07-15 14:50:00',
        'Seraphim units deployed for field testing. Performance exceeds expectations.',
        59,
        30
    ),
    (
        25,
        501,
        '2024-08-10 09:30:00',
        'Helmeppo promoted to Captain rank. Assigned to SWORD operations.',
        25,
        23
    ),
    (
        17,
        601,
        '2024-08-25 11:45:00',
        'Blackbeard Pirates expanding territory. Multiple island takeovers reported.',
        13,
        36
    ),
    (
        18,
        701,
        '2024-01-20 12:00:00',
        'Warlord system officially abolished. All former Warlords now wanted pirates.',
        NULL,
        31
    ),
    (
        19,
        801,
        '2024-02-28 10:15:00',
        'Fishman Island threatened by new pirate factions. Increased patrols recommended.',
        NULL,
        24
    ),
    (
        16,
        901,
        '2024-03-15 14:30:00',
        'Revolutionary Army confirmed involvement in Lulusia Kingdom incident.',
        30,
        34
    );
-- 14. Populate Threat_Assessment (Quaternary Relationship)
INSERT INTO Threat_Assessment (
        Person_ID,
        Fruit_ID,
        Org_ID,
        Level,
        Assessment_Date
    )
VALUES -- Luffy assessments
    (1, 'ZN-001', 1, 5, '2024-08-20'),
    (1, 'ZN-001', 15, 5, '2024-08-22'),
    -- Kaido assessment
    (11, 'ZN-003', 2, 5, '2020-01-15'),
    (11, 'ZN-003', 15, 5, '2020-01-15'),
    -- Big Mom assessment
    (12, 'PM-003', 3, 5, '2020-01-15'),
    -- Blackbeard assessment
    (13, 'LG-001', 4, 5, '2024-01-20'),
    (13, 'ZN-004', 4, 5, '2024-01-20'),
    -- Akainu assessment
    (16, 'LG-002', 15, 5, '2020-02-01'),
    -- Law assessment
    (39, 'PM-012', 7, 4, '2024-08-20'),
    -- Doflamingo assessment
    (37, 'PM-010', 13, 4, '2023-06-01'),
    -- Sabo assessment
    (31, 'PM-008', 18, 4, '2024-02-26'),
    -- Robin assessment
    (7, 'PM-001', 1, 3, '2024-01-15');
-- 15. Populate Major_Incident (Quaternary Relationship)
INSERT INTO Major_Incident (
        Event_Name,
        Event_Date,
        Person_ID,
        Org_ID,
        Territory_ID
    )
VALUES -- Battle of Marineford incidents
    ('Battle of Marineford', '2010-05-12', 15, 6, 23),
    ('Summit War', '2010-05-12', 41, 6, 23),
    ('Summit War', '2010-05-12', 16, 15, 23),
    -- Alabasta incidents
    ('Alabasta Rebellion End', '2023-02-18', 1, 1, 13),
    (
        'Alabasta Rebellion End',
        '2023-02-18',
        36,
        14,
        13
    ),
    (
        'Alabasta Rebellion End',
        '2023-02-18',
        53,
        19,
        13
    ),
    -- Enies Lobby incident
    ('Enies Lobby Incident', '2023-07-12', 1, 1, 18),
    ('Enies Lobby Incident', '2023-07-12', 26, 17, 18),
    -- Dressrosa incidents
    ('Dressrosa Liberation', '2023-06-15', 1, 1, 26),
    ('Dressrosa Liberation', '2023-06-15', 37, 13, 26),
    ('Dressrosa Liberation', '2023-06-15', 39, 7, 26),
    -- Whole Cake Island
    (
        'Whole Cake Island Escape',
        '2024-03-20',
        1,
        1,
        28
    ),
    (
        'Whole Cake Island Escape',
        '2024-03-20',
        12,
        3,
        28
    ),
    -- Wano Liberation
    ('Wano Liberation', '2024-08-15', 1, 1, 29),
    ('Wano Liberation', '2024-08-15', 11, 2, 29),
    ('Wano Liberation', '2024-08-15', 12, 3, 29),
    ('Wano Liberation', '2024-08-15', 39, 7, 29),
    ('Wano Liberation', '2024-08-15', 42, 8, 29),
    -- Fishman Island
    ('Fishman Island Arc', '2024-01-10', 1, 1, 24),
    ('Fishman Island Arc', '2024-01-10', 10, 24, 24),
    -- Punk Hazard
    ('Punk Hazard Incident', '2024-02-05', 1, 1, 25),
    ('Punk Hazard Incident', '2024-02-05', 39, 7, 25),
    -- Lulusia
    ('Lulusia Erasure', '2024-03-01', 29, 16, 34),
    -- Egghead
    ('Egghead Incident', '2024-09-10', 1, 1, 30),
    ('Egghead Incident', '2024-09-10', 59, 16, 30),
    ('Egghead Incident', '2024-09-10', 26, 17, 30),
    -- Reverie
    ('Reverie Incident', '2024-02-25', 31, 18, 31),
    ('Reverie Incident', '2024-02-25', 29, 16, 31);
-- 16. Re-enable Foreign Key Checks
SET FOREIGN_KEY_CHECKS = 1;