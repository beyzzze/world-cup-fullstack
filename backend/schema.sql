-- 1. TABELL FÖR ALLA GRUPPER


CREATE TABLE IF NOT EXISTS groups (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);



-- 2. TABELL FÖR ALLA LAG


CREATE TABLE IF NOT EXISTS teams (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    flag_url TEXT NOT NULL,
    group_id INTEGER NOT NULL,

    FOREIGN KEY (group_id) REFERENCES groups(id)
);



-- 3. TABELL FÖR ALLA SPELARE


CREATE TABLE IF NOT EXISTS players (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    position TEXT NOT NULL,
    age INTEGER NOT NULL,
    club TEXT NOT NULL,
    image_url TEXT,
    team_id INTEGER NOT NULL,

    FOREIGN KEY (team_id) REFERENCES teams(id)
);



-- 4. TABELL FÖR ALLA MATCHER


CREATE TABLE IF NOT EXISTS matches (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    home_team_id INTEGER NOT NULL,
    away_team_id INTEGER NOT NULL,
    match_date TEXT NOT NULL,
    stage TEXT NOT NULL,
    home_score INTEGER,
    away_score INTEGER,
    home_penalties INTEGER,
    away_penalties INTEGER,
    status TEXT NOT NULL DEFAULT 'finished',

    FOREIGN KEY (home_team_id) REFERENCES teams(id),
    FOREIGN KEY (away_team_id) REFERENCES teams(id)
);



-- 5. Groups


INSERT INTO groups (id, name) VALUES
(1, 'Group A'),
(2, 'Group B'),
(3, 'Group C'),
(4, 'Group D'),
(5, 'Group E'),
(6, 'Group F'),
(7, 'Group G'),
(8, 'Group H'),
(9, 'Group I'),
(10, 'Group J'),
(11, 'Group K'),
(12, 'Group L');



-- 6. ALLA 48 LAG


-- Group A
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(1, 'Mexico', 'https://flagcdn.com/w160/mx.png', 1),
(2, 'South Africa', 'https://flagcdn.com/w160/za.png', 1),
(3, 'South Korea', 'https://flagcdn.com/w160/kr.png', 1),
(4, 'Czech Republic', 'https://flagcdn.com/w160/cz.png', 1);


-- Group B
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(5, 'Canada', 'https://flagcdn.com/w160/ca.png', 2),
(6, 'Bosnia and Herzegovina', 'https://flagcdn.com/w160/ba.png', 2),
(7, 'Qatar', 'https://flagcdn.com/w160/qa.png', 2),
(8, 'Switzerland', 'https://flagcdn.com/w160/ch.png', 2);


-- Group C
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(9, 'Brazil', 'https://flagcdn.com/w160/br.png', 3),
(10, 'Morocco', 'https://flagcdn.com/w160/ma.png', 3),
(11, 'Haiti', 'https://flagcdn.com/w160/ht.png', 3),
(12, 'Scotland', 'https://flagcdn.com/w160/gb-sct.png', 3);


-- Group D
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(13, 'USA', 'https://flagcdn.com/w160/us.png', 4),
(14, 'Paraguay', 'https://flagcdn.com/w160/py.png', 4),
(15, 'Australia', 'https://flagcdn.com/w160/au.png', 4),
(16, 'Türkiye', 'https://flagcdn.com/w160/tr.png', 4);


-- Group E
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(17, 'Germany', 'https://flagcdn.com/w160/de.png', 5),
(18, 'Curaçao', 'https://flagcdn.com/w160/cw.png', 5),
(19, 'Côte d''Ivoire', 'https://flagcdn.com/w160/ci.png', 5),
(20, 'Ecuador', 'https://flagcdn.com/w160/ec.png', 5);


-- Group F
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(21, 'Netherlands', 'https://flagcdn.com/w160/nl.png', 6),
(22, 'Japan', 'https://flagcdn.com/w160/jp.png', 6),
(23, 'Sweden', 'https://flagcdn.com/w160/se.png', 6),
(24, 'Tunisia', 'https://flagcdn.com/w160/tn.png', 6);


-- Group G
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(25, 'Belgium', 'https://flagcdn.com/w160/be.png', 7),
(26, 'Egypt', 'https://flagcdn.com/w160/eg.png', 7),
(27, 'Iran', 'https://flagcdn.com/w160/ir.png', 7),
(28, 'New Zealand', 'https://flagcdn.com/w160/nz.png', 7);


-- Group H
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(29, 'Spain', 'https://flagcdn.com/w160/es.png', 8),
(30, 'Cape Verde', 'https://flagcdn.com/w160/cv.png', 8),
(31, 'Saudi Arabia', 'https://flagcdn.com/w160/sa.png', 8),
(32, 'Uruguay', 'https://flagcdn.com/w160/uy.png', 8);


-- Group I
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(33, 'France', 'https://flagcdn.com/w160/fr.png', 9),
(34, 'Senegal', 'https://flagcdn.com/w160/sn.png', 9),
(35, 'Iraq', 'https://flagcdn.com/w160/iq.png', 9),
(36, 'Norway', 'https://flagcdn.com/w160/no.png', 9);


-- Group J
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(37, 'Argentina', 'https://flagcdn.com/w160/ar.png', 10),
(38, 'Algeria', 'https://flagcdn.com/w160/dz.png', 10),
(39, 'Austria', 'https://flagcdn.com/w160/at.png', 10),
(40, 'Jordan', 'https://flagcdn.com/w160/jo.png', 10);


-- Group K
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(41, 'Portugal', 'https://flagcdn.com/w160/pt.png', 11),
(42, 'Colombia', 'https://flagcdn.com/w160/co.png', 11),
(43, 'Uzbekistan', 'https://flagcdn.com/w160/uz.png', 11),
(44, 'DR Kongo', 'https://flagcdn.com/w160/cd.png', 11);


-- Group L
INSERT INTO teams (id, name, flag_url, group_id) VALUES
(45, 'England', 'https://flagcdn.com/w160/gb-eng.png', 12),
(46, 'Croatia', 'https://flagcdn.com/w160/hr.png', 12),
(47, 'Ghana', 'https://flagcdn.com/w160/gh.png', 12),
(48, 'Panama', 'https://flagcdn.com/w160/pa.png', 12);



-- spelare för alla länder
-- SVERIGE - TEAM ID 23

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES

('Viktor Johansson', 'Goalkeeper', 27, 'Stoke City FC', NULL, 23),
('Jacob Widell Zetterström', 'Goalkeeper', 28, 'Derby County FC', NULL, 23),
('Victor Nilsson Lindelöf', 'Defender', 32, 'Aston Villa FC', NULL, 23),
('Isak Hien', 'Defender', 27, 'Atalanta BC', NULL, 23),
('Hjalmar Ekdal', 'Defender', 27, 'Burnley FC', NULL, 23),
('Daniel Svensson', 'Defender', 24, 'Borussia Dortmund', NULL, 23),
('Lucas Bergvall', 'Midfielder', 20, 'Tottenham Hotspur FC', NULL, 23),
('Mattias Svanberg', 'Midfielder', 27, 'VfL Wolfsburg', NULL, 23),
('Anthony Elanga', 'Striker', 24, 'Newcastle United FC', NULL, 23),
('Alexander Isak', 'Striker', 26, 'Liverpool FC', NULL, 23);

-- MEXIKO - TEAM ID 1

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Guillermo Ochoa', 'Goalkeeper', 40, 'AEL Limassol', NULL, 1),
('Edson Álvarez', 'Defender', 28, 'Fenerbahçe', NULL, 1),
('César Montes', 'Defender', 29, 'Lokomotiv Moskva', NULL, 1),
('Johan Vásquez', 'Defender', 27, 'Genoa', NULL, 1),
('Jesús Gallardo', 'Defender', 31, 'Toluca', NULL, 1),
('Gilberto Mora', 'Midfielder', 17, 'Tijuana', NULL, 1),
('Orbelín Pineda', 'Midfielder', 30, 'AEK Aten', NULL, 1),
('Alexis Vega', 'Striker', 28, 'Toluca', NULL, 1),
('Raúl Jiménez', 'Striker', 35, 'Fulham', NULL, 1),
('Santiago Giménez', 'Striker', 25, 'AC Milan', NULL, 1);

-- SYDAFRIKA - TEAM ID 2

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Ronwen Williams', 'Goalkeeper', 34, 'Mamelodi Sundowns', NULL, 2),
('Khuliso Mudau', 'Defender', 31, 'Mamelodi Sundowns', NULL, 2),
('Aubrey Modiba', 'Defender', 31, 'Mamelodi Sundowns', NULL, 2),
('Nkosinathi Sibisi', 'Defender', 30, 'Orlando Pirates', NULL, 2),
('Teboho Mokoena', 'Midfielder', 29, 'Mamelodi Sundowns', NULL, 2),
('Jayden Adams', 'Midfielder', 25, 'Mamelodi Sundowns', NULL, 2),
('Thalente Mbatha', 'Midfielder', 26, 'Orlando Pirates', NULL, 2),
('Lyle Foster', 'Striker', 25, 'Burnley', NULL, 2),
('Oswin Appollis', 'Striker', 24, 'Orlando Pirates', NULL, 2),
('Relebohile Mofokeng', 'Striker', 21, 'Orlando Pirates', NULL, 2);

-- SYDKOREA - TEAM ID 3

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Kim Seung-gyu', 'Goalkeeper', 35, 'FC Tokyo', NULL, 3),
('Kim Min-jae', 'Defender', 29, 'Bayern München', NULL, 3),
('Seol Young-woo', 'Defender', 27, 'Crvena Zvezda', NULL, 3),
('Jens Castrop', 'Defender', 23, 'Borussia Mönchengladbach', NULL, 3),
('Hwang In-beom', 'Midfielder', 29, 'Feyenoord', NULL, 3),
('Lee Jae-sung', 'Midfielder', 33, 'Mainz 05', NULL, 3),
('Lee Kang-in', 'Midfielder', 25, 'Paris Saint-Germain', NULL, 3),
('Hwang Hee-chan', 'Midfielder', 30, 'Wolverhampton', NULL, 3),
('Son Heung-min', 'Striker', 33, 'Los Angeles FC', NULL, 3),
('Cho Gue-sung', 'Striker', 28, 'Midtjylland', NULL, 3);

-- TJECKIEN - TEAM ID 4

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Matej Kovar', 'Goalkeeper', 26, 'Bayer Leverkusen', NULL, 4),
('Vladimir Coufal', 'Defender', 33, 'Hoffenheim', NULL, 4),
('Robin Hranac', 'Defender', 26, 'Hoffenheim', NULL, 4),
('Ladislav Krejci', 'Defender', 27, 'Girona', NULL, 4),
('David Zima', 'Defender', 25, 'Slavia Prag', NULL, 4),
('Tomas Soucek', 'Midfielder', 31, 'West Ham United', NULL, 4),
('Lukas Provod', 'Midfielder', 29, 'Slavia Prag', NULL, 4),
('Pavel Sulc', 'Midfielder', 25, 'Lyon', NULL, 4),
('Adam Hlozek', 'Striker', 23, 'Hoffenheim', NULL, 4),
('Patrik Schick', 'Striker', 30, 'Bayer Leverkusen', NULL, 4);

-- KANADA - TEAM ID 5

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Maxime Crépeau', 'Goalkeeper', 32, 'Portland Timbers', NULL, 5),
('Alphonso Davies', 'Defender', 25, 'Bayern München', NULL, 5),
('Alistair Johnston', 'Defender', 27, 'Celtic', NULL, 5),
('Moïse Bombito', 'Defender', 26, 'Nice', NULL, 5),
('Stephen Eustáquio', 'Midfielder', 29, 'Porto', NULL, 5),
('Ismaël Koné', 'Midfielder', 24, 'Sassuolo', NULL, 5),
('Tajon Buchanan', 'Midfielder', 27, 'Inter', NULL, 5),
('Jonathan David', 'Striker', 26, 'Juventus', NULL, 5),
('Cyle Larin', 'Striker', 31, 'Feyenoord', NULL, 5),
('Jacob Shaffelburg', 'Midfielder', 26, 'Nashville SC', NULL, 5);

-- BOSNIEN OCH HERCEGOVINA - TEAM ID 6

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Nikola Vasilj', 'Goalkeeper', 30, 'St. Pauli', NULL, 6),
('Sead Kolašinac', 'Defender', 33, 'Atalanta', NULL, 6),
('Amar Dedić', 'Defender', 23, 'Benfica', NULL, 6),
('Nikola Katić', 'Defender', 29, 'Schalke 04', NULL, 6),
('Benjamin Tahirović', 'Midfielder', 23, 'Brøndby', NULL, 6),
('Amir Hadžiahmetović', 'Midfielder', 29, 'Hull City', NULL, 6),
('Esmir Bajraktarević', 'Midfielder', 21, 'PSV Eindhoven', NULL, 6),
('Ermedin Demirović', 'Striker', 28, 'Stuttgart', NULL, 6),
('Edin Džeko', 'Striker', 40, 'Fiorentina', NULL, 6),
('Haris Tabaković', 'Striker', 32, 'Borussia Mönchengladbach', NULL, 6);

-- QATAR - TEAM ID 7

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Meshaal Barsham', 'Goalkeeper', 28, 'Al Sadd', NULL, 7),
('Pedro Miguel', 'Defender', 35, 'Al Sadd', NULL, 7),
('Boualem Khoukhi', 'Defender', 35, 'Al Sadd', NULL, 7),
('Hommam Al Amin', 'Defender', 26, 'Al Duhail', NULL, 7),
('Lucas Mendes', 'Defender', 35, 'Al Wakrah', NULL, 7),
('Assim Madibo', 'Midfielder', 29, 'Al Duhail', NULL, 7),
('Jassem Gaber', 'Midfielder', 24, 'Al Arabi', NULL, 7),
('Akram Afif', 'Striker', 29, 'Al Sadd', NULL, 7),
('Almoez Ali', 'Striker', 29, 'Al Duhail', NULL, 7),
('Ahmed Alaaeldin', 'Striker', 33, 'Al Gharafa', NULL, 7);

-- SCHWEIZ - TEAM ID 8

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Gregor Kobel', 'Goalkeeper', 28, 'Borussia Dortmund', NULL, 8),
('Manuel Akanji', 'Defender', 31, 'Inter', NULL, 8),
('Nico Elvedi', 'Defender', 29, 'Borussia Mönchengladbach', NULL, 8),
('Ricardo Rodríguez', 'Defender', 33, 'Real Betis', NULL, 8),
('Silvan Widmer', 'Defender', 33, 'Mainz 05', NULL, 8),
('Granit Xhaka', 'Midfielder', 33, 'Sunderland', NULL, 8),
('Denis Zakaria', 'Midfielder', 29, 'Monaco', NULL, 8),
('Fabian Rieder', 'Midfielder', 24, 'Augsburg', NULL, 8),
('Breel Embolo', 'Striker', 29, 'Monaco', NULL, 8),
('Dan Ndoye', 'Striker', 25, 'Nottingham Forest', NULL, 8);

-- BRASILIEN - TEAM ID 9

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Alisson', 'Goalkeeper', 33, 'Liverpool', NULL, 9),
('Marquinhos', 'Defender', 32, 'Paris Saint-Germain', NULL, 9),
('Gabriel Magalhães', 'Defender', 28, 'Arsenal', NULL, 9),
('Bremer', 'Defender', 29, 'Juventus', NULL, 9),
('Bruno Guimarães', 'Midfielder', 28, 'Newcastle United', NULL, 9),
('Casemiro', 'Midfielder', 34, 'Manchester United', NULL, 9),
('Neymar Junior', 'Striker', 34, 'Santos', NULL, 9),
('Raphinha', 'Striker', 29, 'Barcelona', NULL, 9),
('Vinicius Junior', 'Striker', 26, 'Real Madrid', NULL, 9),
('Gabriel Martinelli', 'Striker', 25, 'Arsenal', NULL, 9);

-- MAROCKO - TEAM ID 10

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Yassine Bounou', 'Goalkeeper', 35, 'Al Hilal', NULL, 10),
('Achraf Hakimi', 'Defender', 27, 'Paris Saint-Germain', NULL, 10),
('Noussair Mazraoui', 'Defender', 28, 'Manchester United', NULL, 10),
('Chadi Riad', 'Defender', 23, 'Crystal Palace', NULL, 10),
('Sofyan Amrabat', 'Midfielder', 29, 'Real Betis', NULL, 10),
('Azzedine Ounahi', 'Midfielder', 26, 'Girona', NULL, 10),
('Bilal El Khannouss', 'Midfielder', 22, 'Stuttgart', NULL, 10),
('Ismael Saibari', 'Midfielder', 25, 'PSV Eindhoven', NULL, 10),
('Brahim Diaz', 'Striker', 27, 'Real Madrid', NULL, 10),
('Ayoub El Kaabi', 'Striker', 33, 'Olympiacos', NULL, 10);

-- HAITI - TEAM ID 11

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Johny Placide', 'Goalkeeper', 38, 'Bastia', NULL, 11),
('Ricardo Ade', 'Defender', 36, 'LDU Quito', NULL, 11),
('Carlens Arcus', 'Defender', 30, 'Angers', NULL, 11),
('Hannes Delcroix', 'Defender', 27, 'Burnley', NULL, 11),
('Jean-Ricner Bellegarde', 'Midfielder', 28, 'Wolverhampton', NULL, 11),
('Danley Jean Jacques', 'Midfielder', 26, 'Philadelphia Union', NULL, 11),
('Josue Casimir', 'Striker', 24, 'Auxerre', NULL, 11),
('Wilson Isidor', 'Striker', 25, 'Sunderland', NULL, 11),
('Duckens Nazon', 'Striker', 32, 'Esteghlal', NULL, 11),
('Frantzdy Pierrot', 'Striker', 31, 'AEK Aten', NULL, 11);

-- SKOTTLAND - TEAM ID 12

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Angus Gunn', 'Goalkeeper', 30, 'Nottingham Forest', NULL, 12),
('Andy Robertson', 'Defender', 32, 'Liverpool', NULL, 12),
('John Souttar', 'Defender', 29, 'Rangers', NULL, 12),
('Aaron Hickey', 'Defender', 24, 'Brentford', NULL, 12),
('Scott McTominay', 'Midfielder', 29, 'Napoli', NULL, 12),
('John McGinn', 'Midfielder', 31, 'Aston Villa', NULL, 12),
('Billy Gilmour', 'Midfielder', 25, 'Napoli', NULL, 12),
('Lewis Ferguson', 'Midfielder', 26, 'Bologna', NULL, 12),
('Che Adams', 'Striker', 30, 'Torino', NULL, 12),
('Lawrence Shankland', 'Striker', 30, 'Hearts', NULL, 12);

-- USA - TEAM ID 13

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Matt Turner', 'Goalkeeper', 32, 'Crystal Palace', NULL, 13),
('Chris Richards', 'Defender', 26, 'Crystal Palace', NULL, 13),
('Antonee Robinson', 'Defender', 28, 'Fulham', NULL, 13),
('Sergiño Dest', 'Defender', 25, 'PSV Eindhoven', NULL, 13),
('Tyler Adams', 'Midfielder', 27, 'Bournemouth', NULL, 13),
('Weston McKennie', 'Midfielder', 27, 'Juventus', NULL, 13),
('Giovanni Reyna', 'Midfielder', 23, 'Borussia Dortmund', NULL, 13),
('Christian Pulisic', 'Striker', 27, 'AC Milan', NULL, 13),
('Folarin Balogun', 'Striker', 25, 'Monaco', NULL, 13),
('Timothy Weah', 'Striker', 26, 'Marseille', NULL, 13);

-- PARAGUAY - TEAM ID 14

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Roberto Fernandez', 'Goalkeeper', 38, 'Botafogo', NULL, 14),
('Gustavo Gomez', 'Defender', 33, 'Palmeiras', NULL, 14),
('Junior Alonso', 'Defender', 33, 'Atletico Mineiro', NULL, 14),
('Omar Alderete', 'Defender', 29, 'Getafe', NULL, 14),
('Diego Gomez', 'Midfielder', 23, 'Brighton', NULL, 14),
('Andres Cubas', 'Midfielder', 30, 'Vancouver Whitecaps', NULL, 14),
('Miguel Almiron', 'Midfielder', 32, 'Atlanta United', NULL, 14),
('Julio Enciso', 'Striker', 22, 'Ipswich Town', NULL, 14),
('Antonio Sanabria', 'Striker', 30, 'Torino', NULL, 14),
('Alex Arce', 'Striker', 31, 'Independiente Rivadavia', NULL, 14);

-- AUSTRALIEN - TEAM ID 15

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Mathew Ryan', 'Goalkeeper', 34, 'Lens', NULL, 15),
('Harry Souttar', 'Defender', 27, 'Leicester City', NULL, 15),
('Kye Rowles', 'Defender', 28, 'DC United', NULL, 15),
('Aziz Behich', 'Defender', 35, 'Melbourne City', NULL, 15),
('Jackson Irvine', 'Midfielder', 33, 'St. Pauli', NULL, 15),
('Aiden ONeill', 'Midfielder', 28, 'Standard Liege', NULL, 15),
('Riley McGree', 'Midfielder', 27, 'Middlesbrough', NULL, 15),
('Cristian Volpato', 'Midfielder', 22, 'Sassuolo', NULL, 15),
('Mitchell Duke', 'Striker', 35, 'Machida Zelvia', NULL, 15),
('Nestory Irankunda', 'Striker', 20, 'Bayern München', NULL, 15);

-- TURKIET - TEAM ID 16

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Ugurcan Cakir', 'Goalkeeper', 30, 'Glatasaray', NULL, 16),
('Merih Demiral', 'Defender', 28, 'Al Ahli', NULL, 16),
('Abdulkerim Bardakci', 'Defender', 31, 'Galatasaray', NULL, 16),
('Mert Muldur', 'Defender', 27, 'Fenerbahce', NULL, 16),
('Hakan Calhanoglu', 'Midfielder', 32, 'Inter', NULL, 16),
('Orkun Kokcu', 'Midfielder', 25, 'Beșiktas', NULL, 16),
('Arda Guler', 'Midfielder', 21, 'Real Madrid', NULL, 16),
('Kenan Yildiz', 'Striker', 21, 'Juventus', NULL, 16),
('Kerem Akturkoglu', 'Striker', 27, 'Fenerbahce', NULL, 16),
('Baris Alper Yilmaz', 'Striker', 26, 'Galatasaray', NULL, 16);

-- TYSKLAND - TEAM ID 17

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Manuel Neuer', 'Goalkeeper', 40, 'Bayern München', NULL, 17),
('Antonio Rudiger', 'Defender', 33, 'Real Madrid', NULL, 17),
('Nico Schlotterbeck', 'Defender', 26, 'Borussia Dortmund', NULL, 17),
('Jonathan Tah', 'Defender', 30, 'Bayern München', NULL, 17),
('Joshua Kimmich', 'Midfielder', 31, 'Bayern München', NULL, 17),
('Jamal Musiala', 'Midfielder', 23, 'Bayern München', NULL, 17),
('Florian Wirtz', 'Midfielder', 23, 'Liverpool', NULL, 17),
('Leroy Sane', 'Midfielder', 30, 'Galatasaray', NULL, 17),
('Kai Havertz', 'Striker', 27, 'Arsenal', NULL, 17),
('Nick Woltemade', 'Striker', 24, 'Newcastle United', NULL, 17);

-- CURACAO - TEAM ID 18

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Eloy Room', 'Goalkeeper', 37, 'Cercle Brugge', NULL, 18),
('Riechedly Bazoer', 'Defender', 29, 'Konyaspor', NULL, 18),
('Jurien Gaari', 'Defender', 32, 'RKC Waalwijk', NULL, 18),
('Roshon van Eijma', 'Defender', 27, 'RKC Waalwijk', NULL, 18),
('Leandro Bacuna', 'Midfielder', 34, 'Bandirmaspor', NULL, 18),
('Juninho Bacuna', 'Midfielder', 28, 'Al-Wehda', NULL, 18),
('Livano Comenencia', 'Midfielder', 22, 'FC Zürich', NULL, 18),
('Tahith Chong', 'Striker', 26, 'Sheffield United', NULL, 18),
('Kenji Gorre', 'Striker', 31, 'Maccabi Haifa', NULL, 18),
('Jurgen Locadia', 'Striker', 32, 'Intercity', NULL, 18);

-- ELFENBENSKUSTEN - TEAM ID 19

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Yahia Fofana', 'Goalkeeper', 25, 'Caykur Rizespor', NULL, 19),
('Evan Ndicka', 'Defender', 26, 'Roma', NULL, 19),
('Ousmane Diomande', 'Defender', 22, 'Sporting CP', NULL, 19),
('Wilfried Singo', 'Defender', 25, 'Galatasaray', NULL, 19),
('Franck Kessie', 'Midfielder', 29, 'Al Ahli', NULL, 19),
('Ibrahim Sangare', 'Midfielder', 28, 'Nottingham Forest', NULL, 19),
('Seko Fofana', 'Midfielder', 31, 'Porto', NULL, 19),
('Simon Adingra', 'Striker', 24, 'Monaco', NULL, 19),
('Amad Diallo', 'Striker', 23, 'Manchester United', NULL, 19),
('Nicolas Pepe', 'Striker', 31, 'Villarreal', NULL, 19);

-- ECUADOR - TEAM ID 20

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Hernan Galindez', 'Goalkeeper', 39, 'Huracan', NULL, 20),
('Willian Pacho', 'Defender', 24, 'Paris Saint-Germain', NULL, 20),
('Piero Hincapie', 'Defender', 24, 'Bayer Leverkusen', NULL, 20),
('Pervis Estupinan', 'Defender', 28, 'AC Milan', NULL, 20),
('Angelo Preciado', 'Defender', 28, 'Sparta Prag', NULL, 20),
('Moises Caicedo', 'Midfielder', 24, 'Chelsea', NULL, 20),
('Alan Franco', 'Midfielder', 27, 'Atletico Mineiro', NULL, 20),
('Kendry Paez', 'Midfielder', 19, 'Chelsea', NULL, 20),
('Gonzalo Plata', 'Striker', 25, 'Flamengo', NULL, 20),
('Enner Valencia', 'Striker', 36, 'Internacional', NULL, 20);

-- NEDERLÄNDERNA - TEAM ID 21

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Bart Verbruggen', 'Goalkeeper', 23, 'Brighton & Hove Albion', NULL, 21),
('Virgil van Dijk', 'Defender', 34, 'Liverpool', NULL, 21),
('Denzel Dumfries', 'Defender', 30, 'Inter', NULL, 21),
('Nathan Ake', 'Defender', 31, 'Fenerbahce', NULL, 21),
('Frenkie de Jong', 'Midfielder', 29, 'Barcelona', NULL, 21),
('Ryan Gravenberch', 'Midfielder', 24, 'Liverpool', NULL, 21),
('Tijjani Reijnders', 'Midfielder', 27, 'Manchester City', NULL, 21),
('Cody Gakpo', 'Striker', 27, 'Liverpool', NULL, 21),
('Memphis Depay', 'Striker', 32, 'Corinthians', NULL, 21),
('Donyell Malen', 'Striker', 27, 'Roma', NULL, 21);

-- JAPAN - TEAM ID 22

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Zion Suzuki', 'Goalkeeper', 23, 'Parma', NULL, 22),
('Ko Itakura', 'Defender', 29, 'Ajax', NULL, 22),
('Takehiro Tomiyasu', 'Defender', 27, 'Ajax', NULL, 22),
('Hiroki Ito', 'Defender', 27, 'Bayern München', NULL, 22),
('Wataru Endo', 'Midfielder', 33, 'Liverpool', NULL, 22),
('Daichi Kamada', 'Midfielder', 29, 'Crystal Palace', NULL, 22),
('Takefusa Kubo', 'Midfielder', 25, 'Real Sociedad', NULL, 22),
('Ritsu Doan', 'Midfielder', 28, 'Eintracht Frankfurt', NULL, 22),
('Daizen Maeda', 'Striker', 28, 'Celtic', NULL, 22),
('Ayase Ueda', 'Striker', 27, 'Feyenoord', NULL, 22);

-- TUNISIEN - TEAM ID 24

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Aymen Dahmen', 'Goalkeeper', 29, 'CS Sfaxien', NULL, 24),
('Ali Abdi', 'Defender', 32, 'Nice', NULL, 24),
('Montassar Talbi', 'Defender', 28, 'Lorient', NULL, 24),
('Omar Rekik', 'Defender', 24, 'Heracles Almelo', NULL, 24),
('Ellyes Skhiri', 'Midfielder', 31, 'Eintracht Frankfurt', NULL, 24),
('Hannibal Mejbri', 'Midfielder', 23, 'Burnley', NULL, 24),
('Mohamed Ali Ben Romdhane', 'Midfielder', 26, 'Al Ahly', NULL, 24),
('Elias Achouri', 'Striker', 27, 'FC Copenhagen', NULL, 24),
('Seifeddine Jaziri', 'Striker', 33, 'Zamalek', NULL, 24),
('Hazem Mastouri', 'Striker', 28, 'Dynamo Makhachkala', NULL, 24);

-- BELGIEN - TEAM ID 25

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Thibaut Courtois', 'Goalkeeper', 34, 'Real Madrid', NULL, 25),
('Thomas Meunier', 'Defender', 34, 'Lille', NULL, 25),
('Arthur Theate', 'Defender', 26, 'Eintracht Frankfurt', NULL, 25),
('Zeno Debast', 'Defender', 22, 'Sporting CP', NULL, 25),
('Kevin De Bruyne', 'Midfielder', 35, 'Napoli', NULL, 25),
('Youri Tielemans', 'Midfielder', 29, 'Aston Villa', NULL, 25),
('Amadou Onana', 'Midfielder', 24, 'Aston Villa', NULL, 25),
('Jeremy Doku', 'Striker', 24, 'Manchester City', NULL, 25),
('Leandro Trossard', 'Striker', 31, 'Besiktas', NULL, 25),
('Romelu Lukaku', 'Striker', 33, 'Napoli', NULL, 25);

-- EGYPTEN - TEAM ID 26

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Mohamed El Shenawy', 'Goalkeeper', 37, 'Al Ahly', NULL, 26),
('Mohamed Hany', 'Defender', 30, 'Al Ahly', NULL, 26),
('Ahmed Hegazi', 'Defender', 35, 'NEOM', NULL, 26),
('Mohamed Hamdi', 'Defender', 31, 'Pyramids FC', NULL, 26),
('Hamdi Fathi', 'Midfielder', 31, 'Al Wakrah', NULL, 26),
('Ahmed Sayed Zizo', 'Midfielder', 30, 'Al Ahly', NULL, 26),
('Trezeguet', 'Midfielder', 31, 'Al Ahly', NULL, 26),
('Mohamed Salah', 'Striker', 34, 'Trabzonspor', NULL, 26),
('Omar Marmoush', 'Striker', 27, 'Manchester City', NULL, 26),
('Mostafa Mohamed', 'Striker', 28, 'Nantes', NULL, 26);

-- IRAN - TEAM ID 27

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Alireza Beiranvand', 'Goalkeeper', 33, 'Tractor', NULL, 27),
('Shoja Khalilzadeh', 'Defender', 37, 'Tractor', NULL, 27),
('Milad Mohammadi', 'Defender', 32, 'Persepolis', NULL, 27),
('Hossein Kanaani', 'Defender', 32, 'Persepolis', NULL, 27),
('Saeid Ezatolahi', 'Midfielder', 29, 'Shabab Al Ahli', NULL, 27),
('Saman Ghoddos', 'Midfielder', 32, 'Kalba', NULL, 27),
('Ali Gholizadeh', 'Midfielder', 30, 'Lech Poznan', NULL, 27),
('Alireza Jahanbakhsh', 'Striker', 32, 'Dender', NULL, 27),
('Mehdi Taremi', 'Striker', 34, 'Olympiacos', NULL, 27),
('Mohammad Mohebi', 'Striker', 27, 'Rostov', NULL, 27);

-- NYA ZEELAND - TEAM ID 28

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Max Crocombe', 'Goalkeeper', 32, 'Millwall', NULL, 28),
('Michael Boxall', 'Defender', 37, 'Minnesota United', NULL, 28),
('Liberato Cacace', 'Defender', 25, 'Wrexham', NULL, 28),
('Finn Surman', 'Defender', 22, 'Portland Timbers', NULL, 28),
('Joe Bell', 'Midfielder', 27, 'Viking FK', NULL, 28),
('Marko Stamenic', 'Midfielder', 24, 'Swansea City', NULL, 28),
('Matt Garbett', 'Midfielder', 24, 'Peterborough United', NULL, 28),
('Sarpreet Singh', 'Midfielder', 27, 'Wellington Phoenix', NULL, 28),
('Chris Wood', 'Striker', 34, 'Nottingham Forest', NULL, 28),
('Ben Waine', 'Striker', 25, 'Port Vale', NULL, 28);

-- SPANIEN - TEAM ID 29

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Unai Simon', 'Goalkeeper', 29, 'Athletic Club', NULL, 29),
('Pau Cubarsi', 'Defender', 19, 'Barcelona', NULL, 29),
('Marc Cucurella', 'Defender', 27, 'Real Madrid', NULL, 29),
('Pedro Porro', 'Defender', 26, 'Tottenham Hotspur', NULL, 29),
('Rodri', 'Midfielder', 30, 'Manchester City', NULL, 29),
('Pedri', 'Midfielder', 23, 'Barcelona', NULL, 29),
('Martin Zubimendi', 'Midfielder', 27, 'Arsenal', NULL, 29),
('Mikel Merino', 'Midfielder', 30, 'Arsenal', NULL, 29),
('Lamine Yamal', 'Striker', 19, 'Barcelona', NULL, 29),
('Nico Williams', 'Striker', 24, 'Athletic Club', NULL, 29),
('Mikel Oyarzabal', 'Striker', 29, 'Real Sociedad', NULL, 29);

-- KAP VERDE - TEAM ID 30

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Vozinha', 'Goalkeeper', 40, 'Chaves', NULL, 30),
('Roberto Lopes', 'Defender', 34, 'Shamrock Rovers', NULL, 30),
('Steven Moreira', 'Defender', 31, 'Columbus Crew', NULL, 30),
('Logan Costa', 'Defender', 25, 'Villarreal', NULL, 30),
('Kevin Pina', 'Midfielder', 29, 'Krasnodar', NULL, 30),
('Jamiro Monteiro', 'Midfielder', 32, 'PEC Zwolle', NULL, 30),
('Telmo Arcanjo', 'Midfielder', 25, 'Vitoria de Guimaraes', NULL, 30),
('Ryan Mendes', 'Striker', 36, 'Kocaelispor', NULL, 30),
('Dailon Livramento', 'Striker', 25, 'Hellas Verona', NULL, 30),
('Jovane Cabral', 'Striker', 28, 'Estrela Amadora', NULL, 30);

-- SAUDIARABIEN - TEAM ID 31

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Mohammed Al Owais', 'Goalkeeper', 34, 'Al Hilal', NULL, 31),
('Saud Abdulhamid', 'Defender', 27, 'Lens', NULL, 31),
('Hassan Tambakti', 'Defender', 27, 'Al Hilal', NULL, 31),
('Abdulelah Al Amri', 'Defender', 29, 'Al Nassr', NULL, 31),
('Moteb Al Harbi', 'Defender', 26, 'Al Hilal', NULL, 31),
('Mohammed Kanno', 'Midfielder', 31, 'Al Hilal', NULL, 31),
('Musab Al Juwayr', 'Midfielder', 22, 'Al Qadsiah', NULL, 31),
('Nasser Al Dawsari', 'Midfielder', 27, 'Al Hilal', NULL, 31),
('Salem Al Dawsari', 'Striker', 34, 'Al Hilal', NULL, 31),
('Feras Al Brikan', 'Striker', 26, 'Al Ahli', NULL, 31);

-- URUGUAY - TEAM ID 32

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Fernando Muslera', 'Goalkeeper', 40, 'Estudiantes', NULL, 32),
('Ronald Araujo', 'Defender', 27, 'Barcelona', NULL, 32),
('Jose Maria Gimenez', 'Defender', 31, 'Atletico Madrid', NULL, 32),
('Mathias Olivera', 'Defender', 28, 'Napoli', NULL, 32),
('Federico Valverde', 'Midfielder', 28, 'Real Madrid', NULL, 32),
('Rodrigo Bentancur', 'Midfielder', 29, 'Tottenham Hotspur', NULL, 32),
('Manuel Ugarte', 'Midfielder', 25, 'Manchester United', NULL, 32),
('Giorgian de Arrascaeta', 'Midfielder', 32, 'Flamengo', NULL, 32),
('Facundo Pellistri', 'Striker', 24, 'Panathinaikos', NULL, 32),
('Darwin Nunez', 'Striker', 27, 'Al Hilal', NULL, 32);

-- FRANKRIKE - TEAM ID 33

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Mike Maignan', 'Goalkeeper', 30, 'AC Milan', NULL, 33),
('William Saliba', 'Defender', 25, 'Arsenal', NULL, 33),
('Dayot Upamecano', 'Defender', 27, 'Bayern München', NULL, 33),
('Jules Kounde', 'Defender', 27, 'Barcelona', NULL, 33),
('Aurelien Tchouameni', 'Midfielder', 26, 'Real Madrid', NULL, 33),
('N Golo Kante', 'Midfielder', 35, 'Fenerbahce', NULL, 33),
('Manu Kone', 'Midfielder', 25, 'Roma', NULL, 33),
('Michael Olise', 'Striker', 24, 'Bayern München', NULL, 33),
('Ousmane Dembele', 'Striker', 29, 'Paris Saint-Germain', NULL, 33),
('Desire Doue', 'Striker', 21, 'Paris Saint-Germain', NULL, 33),
('Bradley Barcola', 'Striker', 23, 'Paris Saint-Germain', NULL, 33),
('Kylian Mbappe', 'Striker', 27, 'Real Madrid', NULL, 33);

-- SENEGAL - TEAM ID 34

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Edouard Mendy', 'Goalkeeper', 34, 'Al Ahli', NULL, 34),
('Kalidou Koulibaly', 'Defender', 35, 'Al Hilal', NULL, 34),
('Moussa Niakhate', 'Defender', 30, 'Lyon', NULL, 34),
('Ismail Jakops', 'Defender', 26, 'Galatasaray', NULL, 34),
('Idrissa Gana Gueye', 'Midfielder', 36, 'Everton', NULL, 34),
('Pape Matar Sarr', 'Midfielder', 23, 'Tottenham Hotspur', NULL, 34),
('Habib Diarra', 'Midfielder', 22, 'Sunderland', NULL, 34),
('Sadio Mane', 'Striker', 34, 'Al Nassr', NULL, 34),
('Ismaila Sarr', 'Striker', 28, 'Crystal Palace', NULL, 34),
('Iliman Ndiaye', 'Striker', 26, 'Everton', NULL, 34);

-- IRAK - TEAM ID 35

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Jalal Hassan', 'Goalkeeper', 35, 'Al Zawraa', NULL, 35),
('Rebin Sulaka', 'Defender', 34, 'FC Schaffhausen', NULL, 35),
('Frans Putros', 'Defender', 33, 'Port FC', NULL, 35),
('Hussein Ali', 'Defender', 24, 'Heerenveen', NULL, 35),
('Amir Al Ammari', 'Midfielder', 28, 'Cracovia', NULL, 35),
('Zidane Iqbal', 'Midfielder', 23, 'Utrecht', NULL, 35),
('Youssef Amyn', 'Midfielder', 22, 'Dynamo Dresden', NULL, 35),
('Ali Jasim', 'Striker', 22, 'Como', NULL, 35),
('Ali Al Hamadi', 'Striker', 24, 'Ipswich Town', NULL, 35),
('Aymen Hussein', 'Striker', 30, 'Al Khor', NULL, 35);

-- NORGE - TEAM ID 36

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Orjan Nyland', 'Goalkeeper', 35, 'Sevilla', NULL, 36),
('Kristoffer Ajer', 'Defender', 28, 'Brentford', NULL, 36),
('Leo Ostigard', 'Defender', 26, 'Genoa', NULL, 36),
('Julian Ryerson', 'Defender', 28, 'Borussia Dortmund', NULL, 36),
('Sander Berge', 'Midfielder', 28, 'Fulham', NULL, 36),
('Martin Odegaard', 'Midfielder', 27, 'Arsenal', NULL, 36),
('Antonio Nusa', 'Midfielder', 21, 'RB Leipzig', NULL, 36),
('Erling Haaland', 'Striker', 25, 'Manchester City', NULL, 36),
('Alexander Sorloth', 'Striker', 30, 'Atletico Madrid', NULL, 36),
('Jorgen Strand Larsen', 'Striker', 26, 'Wolverhampton', NULL, 36);

-- ARGENTINA - TEAM ID 37

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Emiliano Martinez', 'Goalkeeper', 33, 'Aston Villa', NULL, 37),
('Cristian Romero', 'Defender', 28, 'Tottenham Hotspur', NULL, 37),
('Lisandro Martinez', 'Defender', 28, 'Manchester United', NULL, 37),
('Nahuel Molina', 'Defender', 28, 'Atletico Madrid', NULL, 37),
('Rodrigo De Paul', 'Midfielder', 32, 'Inter Miami', NULL, 37),
('Alexis Mac Allister', 'Midfielder', 27, 'Liverpool', NULL, 37),
('Enzo Fernandez', 'Midfielder', 25, 'Chelsea', NULL, 37),
('Lionel Messi', 'Striker', 39, 'Inter Miami', NULL, 37),
('Julian Alvarez', 'Striker', 26, 'Atletico Madrid', NULL, 37),
('Lautaro Martinez', 'Striker', 28, 'Inter', NULL, 37);

-- ALGERIET - TEAM ID 38

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Luca Zidane', 'Goalkeeper', 28, 'Granada', NULL, 38),
('Aissa Mandi', 'Defender', 34, 'Lille', NULL, 38),
('Ramy Bensebaini', 'Defender', 31, 'Borussia Dortmund', NULL, 38),
('Jaouen Hadjam', 'Defender', 23, 'Young Boys', NULL, 38),
('Nabil Bentaleb', 'Midfielder', 31, 'Lille', NULL, 38),
('Houssem Aouar', 'Midfielder', 28, 'Al Ittihad', NULL, 38),
('Fares Chaibi', 'Midfielder', 23, 'Eintracht Frankfurt', NULL, 38),
('Ibrahim Maza', 'Midfielder', 20, 'Bayer Leverkusen', NULL, 38),
('Riyad Mahrez', 'Striker', 35, 'Al Ahli', NULL, 38),
('Mohamed Amoura', 'Striker', 26, 'Wolfsburg', NULL, 38);

-- ÖSTERRIKE - TEAM ID 39

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Alexander Schlager', 'Goalkeeper', 30, 'Red Bull Salzburg', NULL, 39),
('David Alaba', 'Defender', 34, 'Real Madrid', NULL, 39),
('Philipp Lienhart', 'Defender', 30, 'Freiburg', NULL, 39),
('Stefan Posch', 'Defender', 29, 'Bologna', NULL, 39),
('Konrad Laimer', 'Midfielder', 29, 'Bayern München', NULL, 39),
('Nicolas Seiwald', 'Midfielder', 25, 'RB Leipzig', NULL, 39),
('Marcel Sabitzer', 'Midfielder', 32, 'Borussia Dortmund', NULL, 39),
('Romano Schmid', 'Midfielder', 26, 'Werder Bremen', NULL, 39),
('Michael Gregoritsch', 'Striker', 32, 'Freiburg', NULL, 39),
('Marko Arnautovic', 'Striker', 37, 'Red Star Belgrade', NULL, 39);

-- JORDANIEN - TEAM ID 40

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Yazeed Abu Layla', 'Goalkeeper', 33, 'Al Hussein', NULL, 40),
('Ehsan Haddad', 'Defender', 32, 'Al Hussein', NULL, 40),
('Abdallah Nasib', 'Defender', 32, 'Al Hussein', NULL, 40),
('Yazan Al Arab', 'Defender', 30, 'FC Seoul', NULL, 40),
('Nizar Al Rashdan', 'Midfielder', 27, 'Al Faisaly', NULL, 40),
('Noor Al Rawabdeh', 'Midfielder', 29, 'Selangor', NULL, 40),
('Mahmoud Al Mardi', 'Midfielder', 32, 'Al Hussein', NULL, 40),
('Ali Olwan', 'Striker', 26, 'Selangor', NULL, 40),
('Mousa Al Tamari', 'Striker', 29, 'Rennes', NULL, 40),
('Mohammad Abu Zrayq', 'Striker', 28, 'Al Shorta', NULL, 40);

-- PORTUGAL - TEAM ID 41

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Diogo Costa', 'Goalkeeper', 26, 'Porto', NULL, 41),
('Ruben Dias', 'Defender', 29, 'Manchester City', NULL, 41),
('Nuno Mendes', 'Defender', 24, 'Paris Saint-Germain', NULL, 41),
('Joao Cancelo', 'Defender', 32, 'Al Hilal', NULL, 41),
('Bruno Fernandes', 'Midfielder', 31, 'Manchester United', NULL, 41),
('Bernardo Silva', 'Midfielder', 31, 'Manchester City', NULL, 41),
('Vitinha', 'Midfielder', 26, 'Paris Saint-Germain', NULL, 41),
('Rafael Leao', 'Striker', 27, 'AC Milan', NULL, 41),
('Goncalo Ramos', 'Striker', 25, 'Paris Saint-Germain', NULL, 41),
('Cristiano Ronaldo', 'Striker', 41, 'Al Nassr', NULL, 41);

-- COLOMBIA - TEAM ID 42

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Camilo Vargas', 'Goalkeeper', 37, 'Atlas', NULL, 42),
('Daniel Munoz', 'Defender', 30, 'Crystal Palace', NULL, 42),
('Davinson Sanchez', 'Defender', 30, 'Galatasaray', NULL, 42),
('Jhon Lucumi', 'Defender', 28, 'Bologna', NULL, 42),
('Jefferson Lerma', 'Midfielder', 31, 'Crystal Palace', NULL, 42),
('Richard Rios', 'Midfielder', 26, 'Benfica', NULL, 42),
('Jhon Arias', 'Midfielder', 28, 'Wolverhampton', NULL, 42),
('James Rodriguez', 'Midfielder', 35, 'Minnesota United', NULL, 42),
('Luis Diaz', 'Striker', 29, 'Bayern München', NULL, 42),
('Jhon Cordoba', 'Striker', 33, 'Krasnodar', NULL, 42);

-- UZBEKISTAN - TEAM ID 43

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Utkir Yusupov', 'Goalkeeper', 35, 'Foolad', NULL, 43),
('Abdukodir Khusanov', 'Defender', 22, 'Manchester City', NULL, 43),
('Khojiakbar Alijonov', 'Defender', 29, 'Pakhtakor', NULL, 43),
('Rustam Ashurmatov', 'Defender', 30, 'Rubin Kazan', NULL, 43),
('Farrukh Sayfiev', 'Defender', 35, 'Navbahor', NULL, 43),
('Otabek Shukurov', 'Midfielder', 30, 'Al Fayha', NULL, 43),
('Dostonbek Khamdamov', 'Midfielder', 30, 'Pakhtakor', NULL, 43),
('Abbosbek Fayzullaev', 'Striker', 22, 'Istanbul Basaksehir', NULL, 43),
('Eldor Shomurodov', 'Striker', 31, 'Istanbul Basaksehir', NULL, 43),
('Oston Urunov', 'Striker', 25, 'Persepolis', NULL, 43);

-- DR KONGO - TEAM ID 44

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Lionel Mpasi', 'Goalkeeper', 31, 'Le Havre', NULL, 44),
('Chancel Mbemba', 'Defender', 31, 'Lille', NULL, 44),
('Aaron Wan-Bissaka', 'Defender', 28, 'West Ham United', NULL, 44),
('Axel Tuanzebe', 'Defender', 28, 'Burnley', NULL, 44),
('Arthur Masuaku', 'Defender', 32, 'Lens', NULL, 44),
('Noah Sadiki', 'Midfielder', 21, 'Sunderland', NULL, 44),
('Ngalayel Mukau', 'Midfielder', 21, 'Lille', NULL, 44),
('Cedric Bakambu', 'Striker', 35, 'Real Betis', NULL, 44),
('Yoane Wissa', 'Striker', 29, 'Newcastle United', NULL, 44),
('Fiston Mayele', 'Striker', 32, 'Pyramids', NULL, 44);

-- ENGLAND - TEAM ID 45

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Jordan Pickford', 'Goalkeeper', 32, 'Everton', NULL, 45),
('John Stones', 'Defender', 32, 'Manchester City', NULL, 45),
('Marc Guehi', 'Defender', 26, 'Crystal Palace', NULL, 45),
('Reece James', 'Defender', 26, 'Chelsea', NULL, 45),
('Declan Rice', 'Midfielder', 27, 'Arsenal', NULL, 45),
('Jude Bellingham', 'Midfielder', 23, 'Real Madrid', NULL, 45),
('Cole Palmer', 'Midfielder', 24, 'Chelsea', NULL, 45),
('Bukayo Saka', 'Striker', 24, 'Arsenal', NULL, 45),
('Anthony Gordon', 'Striker', 25, 'Newcastle United', NULL, 45),
('Harry Kane', 'Striker', 32, 'Bayern München', NULL, 45);

-- KROATIEN - TEAM ID 46

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Dominik Livakovic', 'Goalkeeper', 31, 'Fenerbahce', NULL, 46),
('Josko Gvardiol', 'Defender', 24, 'Manchester City', NULL, 46),
('Josip Stanisic', 'Defender', 26, 'Bayern München', NULL, 46),
('Josip Sutalo', 'Defender', 26, 'Ajax', NULL, 46),
('Luka Modric', 'Midfielder', 40, 'AC Milan', NULL, 46),
('Mateo Kovacic', 'Midfielder', 32, 'Manchester City', NULL, 46),
('Mario Pasalic', 'Midfielder', 31, 'Atalanta', NULL, 46),
('Nikola Vlasic', 'Midfielder', 28, 'Torino', NULL, 46),
('Andrej Kramaric', 'Striker', 35, 'Hoffenheim', NULL, 46),
('Ante Budimir', 'Striker', 35, 'Osasuna', NULL, 46);

-- GHANA - TEAM ID 47

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Benjamin Asare', 'Goalkeeper', 33, 'Hearts of Oak', NULL, 47),
('Alexander Djiku', 'Defender', 31, 'Fenerbahce', NULL, 47),
('Mohammed Salisu', 'Defender', 27, 'Monaco', NULL, 47),
('Tariq Lamptey', 'Defender', 25, 'Fiorentina', NULL, 47),
('Thomas Partey', 'Midfielder', 33, 'Villarreal', NULL, 47),
('Elisha Owusu', 'Midfielder', 28, 'Auxerre', NULL, 47),
('Abdul Fatawu Issahaku', 'Midfielder', 22, 'Leicester City', NULL, 47),
('Jordan Ayew', 'Striker', 34, 'Leicester City', NULL, 47),
('Antoine Semenyo', 'Striker', 26, 'Manchester City', NULL, 47),
('Kamaldeen Sulemana', 'Striker', 24, 'Atalanta', NULL, 47);

-- PANAMA - TEAM ID 48

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Orlando Mosquera', 'Goalkeeper', 31, 'Al Fayha', NULL, 48),
('Michael Murillo', 'Defender', 30, 'Marseille', NULL, 48),
('Fidel Escobar', 'Defender', 31, 'Deportivo Saprissa', NULL, 48),
('Andres Andrade', 'Defender', 27, 'LASK', NULL, 48),
('Adalberto Carrasquilla', 'Midfielder', 27, 'Pumas UNAM', NULL, 48),
('Cristian Martinez', 'Midfielder', 29, 'Maccabi Petah Tikva', NULL, 48),
('Edgar Barcenas', 'Midfielder', 32, 'Mazatlan', NULL, 48),
('Jose Luis Rodriguez', 'Midfielder', 28, 'Juarez', NULL, 48),
('Cecilio Waterman', 'Striker', 35, 'Coquimbo Unido', NULL, 48),
('Jose Fajardo', 'Striker', 32, 'Universidad Catolica', NULL, 48);

-- spelare för matchhändelser

INSERT INTO players
(name, position, age, club, image_url, team_id)
VALUES
('Soufiane Rahimi', 'Anfallare', 30, 'Al Ain', NULL, 10),
('Luc de Fougerolles', 'Försvarare', 20, 'Fulham', NULL, 5),
('Richie Laryea', 'Försvarare', 31, 'Toronto FC', NULL, 5),
('Julian Quinones', 'Anfallare', 29, 'Al Qadsiah', NULL, 1),
('Jarell Quansah', 'Försvarare', 23, 'Bayer Leverkusen', NULL, 45),
('Issa Diop', 'Defender', 29, 'Fulham', NULL, 10),
('Fabian Ruiz', 'Midfielder', 30, 'Paris Saint-Germain', NULL, 29),
('Aymeric Laporte', 'Defender', 32, 'Athletic Club', NULL, 29),
('Charles De Ketelaere', 'Striker', 25, 'Atalanta', NULL, 25),
('Axel Witsel', 'Midfielder', 37, 'Girona', NULL, 25),
('Andreas Schjelderup', 'Midfielder', 22, 'Benfica', NULL, 36),
('Thiago Almada', 'Midfielder', 25, 'Atletico Madrid', NULL, 37),
('Jose Manuel Lopez', 'Striker', 25, 'Palmeiras', NULL, 37),
('Adrien Rabiot', 'Midfielder', 31, 'AC Milan', NULL, 33),
('Elliot Anderson', 'Midfielder', 23, 'Nottingham Forest', NULL, 45),
('Ezri Konsa', 'Defender', 28, 'Aston Villa', NULL, 45),
('Ferran Torres', 'Striker', 26, 'Paris Saint-Germain', NULL, 29),
('Leandro Paredes', 'Midfielder', 32, 'Boca Juniors', NULL, 37),
('Renato Veiga', 'Defender', 23, 'Villareal', NULL, 41),
('Malik Tillman', 'Midfielder', 24, 'Bayer Leverkusen', NULL, 13),
('Hans Vanaken', 'Midfielder', 33, 'Club Brugge', NULL, 25),
('Yasser Ibrahim', 'Defender', 33, 'Al Ahly', NULL, 26),
('Mostafa Zico', 'Striker', 29, 'Pyramids', NULL, 26),
('Marawan Attia', 'Midfielder', 28, 'Al Ahly', NULL, 26),
('Haissem Hassan', 'Striker', 24, 'Real Oviedo', NULL, 26),
('Luis Suarez', 'Striker', 28, 'Sporting CP', NULL, 42),
('Miro Muheim', 'Defender', 28, 'Hamburger SV', NULL, 8);

-- matcher
-- Round of 16

INSERT INTO matches
(
    home_team_id,
    away_team_id,
    match_date,
    stage,
    home_score,
    away_score,
    home_penalties,
    away_penalties,
    status
)
VALUES


-- PAR 0-1 FRA
(14, 33, '2026-07-04', 'Round of 16', 0, 1, NULL, NULL, 'finished'),

-- CAN 0-3 MAR
(5, 10, '2026-07-04', 'Round of 16', 0, 3, NULL, NULL, 'finished'),

-- BRA 1-2 NOR
(9, 36, '2026-07-05', 'Round of 16', 1, 2, NULL, NULL, 'finished'),

-- MEX 2-3 ENG
(1, 45, '2026-07-05', 'Round of 16', 2, 3, NULL, NULL, 'finished'),

-- POR 0-1 ESP
(41, 29, '2026-07-06', 'Round of 16', 0, 1, NULL, NULL, 'finished'),

-- USA 1-4 BEL
(13, 25, '2026-07-06', 'Round of 16', 1, 4, NULL, NULL, 'finished'),

-- ARG 3-2 EGY
(37, 26, '2026-07-07', 'Round of 16', 3, 2, NULL, NULL, 'finished'),

-- SUI 0-0 COL
-- Schweiz vann 4-3 på straffar
(8, 42, '2026-07-07', 'Round of 16', 0, 0, 4, 3, 'finished_on_penalties');

-- Kvartsfinaler

INSERT INTO matches
(
    home_team_id,
    away_team_id,
    match_date,
    stage,
    home_score,
    away_score,
    home_penalties,
    away_penalties,
    status
)
VALUES

-- FRA 2-0 MAR
(33, 10, '2026-07-09', 'Quarterfinal', 2, 0, NULL, NULL, 'finished'),
-- ESP 2-1 BEL
(29, 25, '2026-07-10', 'Quarterfinal', 2, 1, NULL, NULL, 'finished'),
-- NOR 1-2 ENG after extra time
(36, 45, '2026-07-11', 'Quarterfinal', 1, 2, NULL, NULL, 'finished_after_extra_time'),
-- ARG 3-1 SUI after extra time
(37, 8, '2026-07-11', 'Quarterfinal', 3, 1, NULL, NULL, 'finished_after_extra_time');


-- semifinaler

INSERT INTO matches
(
    home_team_id,
    away_team_id,
    match_date,
    stage,
    home_score,
    away_score,
    home_penalties,
    away_penalties,
    status
)
VALUES

-- FRA 0-2 ESP
(33, 29, '2026-07-14', 'Semifinal', 0, 2, NULL, NULL, 'finished'),
-- ENG 1-2 ARG
(45, 37, '2026-07-15', 'Semifinal', 1, 2, NULL, NULL, 'finished');

-- bronsmatch

INSERT INTO matches
(
    home_team_id,
    away_team_id,
    match_date,
    stage,
    home_score,
    away_score,
    home_penalties,
    away_penalties,
    status
)
VALUES

-- FRA 4-6 ENG
(33, 45, '2026-07-18', 'Third Place', 4, 6, NULL, NULL, 'finished');

-- final

INSERT INTO matches
(
    home_team_id,
    away_team_id,
    match_date,
    stage,
    home_score,
    away_score,
    home_penalties,
    away_penalties,
    status
)
VALUES

-- ESP 1-0 ARG
(29, 37, '2026-07-19', 'Final', 1, 0, NULL, NULL, 'finished');

CREATE TABLE IF NOT EXISTS match_events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  match_id INTEGER NOT NULL,
  player_id INTEGER NOT NULL,
  event_type TEXT NOT NULL,
  minute INTEGER NOT NULL,
  FOREIGN KEY (match_id) REFERENCES matches(id),
  FOREIGN KEY (player_id) REFERENCES players(id)
);


-- MATCHHÄNDELSER!!
-- round of 16
-- PAR 0-1 FRA


INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES
(
    (
        SELECT id
        FROM matches
        WHERE home_team_id = 14
          AND away_team_id = 33
          AND stage = 'Round of 16'
    ),

    (
        SELECT id
        FROM players
        WHERE name = 'Kylian Mbappe'
          AND team_id = 33
    ),

    'goal',
    70
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 14 AND away_team_id = 33
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Bradley Barcola' AND team_id = 33),

  'yellow_card',
  19
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 14 AND away_team_id = 33
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Manu Kone' AND team_id = 33),

  'yellow_card',
  81
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 14 AND away_team_id = 33
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Michael Olise' AND team_id = 33),

  'yellow_card',
  97
);

-- round of 16
-- CAN 0-3 MAR

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Azzedine Ounahi' AND team_id = 10),

  'goal',
  50
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Azzedine Ounahi' AND team_id = 10),

  'goal',
  82
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Soufiane Rahimi' AND team_id = 10),

  'goal',
  98
);

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Richie Laryea' AND team_id = 5),

  'yellow_card',
  40
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Jonathan David' AND team_id = 5),

  'yellow_card',
  43
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Azzedine Ounahi' AND team_id = 10),

  'yellow_card',
  44
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Bilal El Khannouss' AND team_id = 10),

  'yellow_card',
  45
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Luc de Fougerolles' AND team_id = 5),

  'yellow_card',
  48
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 5 AND away_team_id = 10
   AND match_date = '2026-07-04'),

  (SELECT id FROM players
   WHERE name = 'Cyle Larin' AND team_id = 5),

  'yellow_card',
  67
);

-- round of 16
-- BRA 1-2 NOR

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 9 AND away_team_id = 36
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Erling Haaland' AND team_id = 36),

  'goal',
  79
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 9 AND away_team_id = 36
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Erling Haaland' AND team_id = 36),

  'goal',
  90
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 9 AND away_team_id = 36
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Neymar Junior' AND team_id = 9),

  'goal',
  100
);

-- round of 16
-- MEX 2-3 ENG

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 1 AND away_team_id = 45
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Jude Bellingham' AND team_id = 45),

  'goal',
  36
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 1 AND away_team_id = 45
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Jude Bellingham' AND team_id = 45),

  'goal',
  38
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 1 AND away_team_id = 45
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Julian Quinones' AND team_id = 1),

  'goal',
  42
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 1 AND away_team_id = 45
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Jarell Quansah' AND team_id = 45),

  'red_card',
  54
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 1 AND away_team_id = 45
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Harry Kane' AND team_id = 45),

  'goal',
  60
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 1 AND away_team_id = 45
   AND match_date = '2026-07-05'),

  (SELECT id FROM players
   WHERE name = 'Raúl Jiménez' AND team_id = 1),

  'goal',
  69
);

-- round of 16
-- POR 0-1 ESP

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 41
   AND away_team_id = 29
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Bernardo Silva'
   AND team_id = 41),

  'yellow_card',
  89
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 41
   AND away_team_id = 29
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Mikel Merino'
   AND team_id = 29),

  'goal',
  91
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 41
   AND away_team_id = 29
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Renato Veiga'
   AND team_id = 41),

  'yellow_card',
  93
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 41
   AND away_team_id = 29
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Ferran Torres'
   AND team_id = 29),

  'yellow_card',
  98
);


-- round of 16
-- USA 1-4 BEL

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 13
   AND away_team_id = 25
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Charles De Ketelaere'
   AND team_id = 25),

  'goal',
  9
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 13
   AND away_team_id = 25
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Malik Tillman'
   AND team_id = 13),

  'goal',
  31
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 13
   AND away_team_id = 25
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Charles De Ketelaere'
   AND team_id = 25),

  'goal',
  33
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 13
   AND away_team_id = 25
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Weston McKennie'
   AND team_id = 13),

  'yellow_card',
  35
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 13
   AND away_team_id = 25
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Hans Vanaken'
   AND team_id = 25),

  'goal',
  57
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 13
   AND away_team_id = 25
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Malik Tillman'
   AND team_id = 13),

  'yellow_card',
  69
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 13
   AND away_team_id = 25
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Romelu Lukaku'
   AND team_id = 25),

  'goal',
  93
);


-- round of 16
-- ARG 3-2 EGY

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 37
   AND away_team_id = 26
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Yasser Ibrahim'
   AND team_id = 26),

  'goal',
  15
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 37
   AND away_team_id = 26
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Mostafa Zico'
   AND team_id = 26),

  'goal',
  67
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 37
   AND away_team_id = 26
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Cristian Romero'
   AND team_id = 37),

  'goal',
  79
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 37
   AND away_team_id = 26
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Lionel Messi'
   AND team_id = 37),

  'goal',
  83
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 37
   AND away_team_id = 26
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Enzo Fernandez'
   AND team_id = 37),

  'goal',
  92
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 37
   AND away_team_id = 26
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Marawan Attia'
   AND team_id = 26),

  'yellow_card',
  98
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 37
   AND away_team_id = 26
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Haissem Hassan'
   AND team_id = 26),

  'yellow_card',
  102
);


-- round of 16
-- SUI 0-0 COL
-- Switzerland won 4-3 on penalties

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
  (SELECT id FROM matches
   WHERE home_team_id = 8
   AND away_team_id = 42
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Granit Xhaka'
   AND team_id = 8),

  'yellow_card',
  51
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 8
   AND away_team_id = 42
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Denis Zakaria'
   AND team_id = 8),

  'yellow_card',
  59
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 8
   AND away_team_id = 42
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Luis Suarez'
   AND team_id = 42),

  'yellow_card',
  60
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 8
   AND away_team_id = 42
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Davinson Sanchez'
   AND team_id = 42),

  'yellow_card',
  95
),

(
  (SELECT id FROM matches
   WHERE home_team_id = 8
   AND away_team_id = 42
   AND stage = 'Round of 16'),

  (SELECT id FROM players
   WHERE name = 'Miro Muheim'
   AND team_id = 8),

  'yellow_card',
  105
);

-- quarterfinal
-- FRA 2-0 MOR

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

-- Kylian Mbappe 60'
(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 10
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Kylian Mbappe'
     AND team_id = 33),

    'goal',
    60
),

-- Issa Diop gult kort 63'
(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 10
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Issa Diop'
     AND team_id = 10),

    'yellow_card',
    63
),

-- Ousmane Dembele 66'
(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 10
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Ousmane Dembele'
     AND team_id = 33),

    'goal',
    66
);

-- quarterfinal
-- ESP 2-1 BEL

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 25
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Fabian Ruiz'
     AND team_id = 29),

    'goal',
    30
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 25
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Charles De Ketelaere'
     AND team_id = 25),

    'goal',
    41
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 25
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Pau Cubarsi'
     AND team_id = 29),

    'yellow_card',
    43
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 25
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Kevin De Bruyne'
     AND team_id = 25),

    'yellow_card',
    85
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 25
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Mikel Merino'
     AND team_id = 29),

    'goal',
    88
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 25
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Aymeric Laporte'
     AND team_id = 29),

    'yellow_card',
    93
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 25
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Axel Witsel'
     AND team_id = 25),

    'yellow_card',
    95
);

-- quarterfinal
-- NOR 1-2 ENG

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
    (SELECT id FROM matches
     WHERE home_team_id = 36
     AND away_team_id = 45
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Andreas Schjelderup'
     AND team_id = 36),

    'goal',
    36
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 36
     AND away_team_id = 45
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Jude Bellingham'
     AND team_id = 45),

    'goal',
    47
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 36
     AND away_team_id = 45
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Jude Bellingham'
     AND team_id = 45),

    'goal',
    93
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 36
     AND away_team_id = 45
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Kristoffer Ajer'
     AND team_id = 36),

    'yellow_card',
    117
);

-- quarterfinal
-- ARG 3-1 SUI

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Alexis Mac Allister'
     AND team_id = 37),

    'goal',
    10
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Breel Embolo'
     AND team_id = 8),

    'yellow_card',
    44
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Dan Ndoye'
     AND team_id = 8),

    'goal',
    67
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Breel Embolo'
     AND team_id = 8),

    'yellow_card',
    72
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Breel Embolo'
     AND team_id = 8),

    'red_card',
    72
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Thiago Almada'
     AND team_id = 37),

    'yellow_card',
    97
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Lautaro Martinez'
     AND team_id = 37),

    'yellow_card',
    98
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Julian Alvarez'
     AND team_id = 37),

    'goal',
    112
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Jose Manuel Lopez'
     AND team_id = 37),

    'yellow_card',
    114
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 37
     AND away_team_id = 8
     AND stage = 'Quarterfinal'),

    (SELECT id FROM players
     WHERE name = 'Lautaro Martinez'
     AND team_id = 37),

    'goal',
    121
);

-- semifinal
-- FRA 0-2 ESP

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 29
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Adrien Rabiot'
     AND team_id = 33),

    'yellow_card',
    9
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 29
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Mikel Oyarzabal'
     AND team_id = 29),

    'goal',
    22
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 29
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Marc Cucurella'
     AND team_id = 29),

    'yellow_card',
    31
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 29
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Pedro Porro'
     AND team_id = 29),

    'goal',
    58
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 29
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Kylian Mbappe'
     AND team_id = 33),

    'yellow_card',
    86
);

-- semifinal
-- ENG 1-2 ARG

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
    (SELECT id FROM matches
     WHERE home_team_id = 45
     AND away_team_id = 37
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Elliot Anderson'
     AND team_id = 45),

    'yellow_card',
    37
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 45
     AND away_team_id = 37
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Lisandro Martinez'
     AND team_id = 37),

    'yellow_card',
    42
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 45
     AND away_team_id = 37
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Cristian Romero'
     AND team_id = 37),

    'yellow_card',
    51
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 45
     AND away_team_id = 37
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Anthony Gordon'
     AND team_id = 45),

    'goal',
    55
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 45
     AND away_team_id = 37
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Enzo Fernandez'
     AND team_id = 37),

    'goal',
    85
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 45
     AND away_team_id = 37
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Lautaro Martinez'
     AND team_id = 37),

    'goal',
    92
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 45
     AND away_team_id = 37
     AND stage = 'Semifinal'),

    (SELECT id FROM players
     WHERE name = 'Rodrigo De Paul'
     AND team_id = 37),

    'yellow_card',
    94
);

-- third place
-- FRANCE 4-6 ENGLAND

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Declan Rice'
     AND team_id = 45),

    'goal',
    3
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Ezri Konsa'
     AND team_id = 45),

    'goal',
    18
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Bukayo Saka'
     AND team_id = 45),

    'goal',
    37
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Bukayo Saka'
     AND team_id = 45),

    'goal',
    46
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Kylian Mbappe'
     AND team_id = 33),

    'goal',
    48
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Bradley Barcola'
     AND team_id = 33),

    'goal',
    54
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Kylian Mbappe'
     AND team_id = 33),

    'goal',
    66
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Bukayo Saka'
     AND team_id = 45),

    'goal',
    87
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Ousmane Dembele'
     AND team_id = 33),

    'goal',
    96
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 33
     AND away_team_id = 45
     AND stage = 'Third Place'),

    (SELECT id FROM players
     WHERE name = 'Jude Bellingham'
     AND team_id = 45),

    'goal',
    98
);


-- final
-- SPA 1-0 ARG

INSERT INTO match_events
(match_id, player_id, event_type, minute)
VALUES

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Lisandro Martinez'
     AND team_id = 37),

    'yellow_card',
    41
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Leandro Paredes'
     AND team_id = 37),

    'yellow_card',
    52
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Enzo Fernandez'
     AND team_id = 37),

    'yellow_card',
    82
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Cristian Romero'
     AND team_id = 37),

    'yellow_card',
    92
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Enzo Fernandez'
     AND team_id = 37),

    'yellow_card',
    93
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Enzo Fernandez'
     AND team_id = 37),

    'red_card',
    93
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Ferran Torres'
     AND team_id = 29),

    'goal',
    106
),

(
    (SELECT id FROM matches
     WHERE home_team_id = 29
     AND away_team_id = 37
     AND stage = 'Final'),

    (SELECT id FROM players
     WHERE name = 'Alexis Mac Allister'
     AND team_id = 37),

    'yellow_card',
    111
);

-- toppskyttar VM 2026

CREATE TABLE IF NOT EXISTS top_scorers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    player_name TEXT NOT NULL,
    team_id INTEGER NOT NULL,
    goals INTEGER NOT NULL,
    ranking INTEGER NOT NULL,
    FOREIGN KEY (team_id) REFERENCES teams(id)
);

INSERT INTO top_scorers
(player_name, team_id, goals, ranking)
VALUES
('Kylian Mbappe', 33, 10, 1),
('Lionel Messi', 37, 8, 2),
('Jude Bellingham', 45, 7, 3),
('Erling Haaland', 36, 7, 4),
('Ousmane Dembele', 33, 6, 5),
('Harry Kane', 45, 6, 6);
