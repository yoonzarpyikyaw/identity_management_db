-- Database အသစ်ဆောက်ခြင်းနှင့် အသုံးပြုခြင်း

CREATE DATABASE identity_management_db;
USE identity_management_db;

-- =======================================================
-- ၂။ MASTER TABLES များ
-- =======================================================

-- (က) ပြည်နယ်နှင့် တိုင်းဒေသကြီးဇယား

CREATE TABLE state_region_tb (
    state_region_id VARCHAR(10) PRIMARY KEY,
    state_region VARCHAR(50) NOT NULL
);

-- (ခ) မှတ်ပုံတင်အမျိုးအစားဇယား

CREATE TABLE nrc_type_tb (
    nrc_type_id VARCHAR(10) PRIMARY KEY,
    nrc_type VARCHAR(10) NOT NULL
);

-- (ဂ) ပတ်သက်မှုပုံစံဇယား

CREATE TABLE relationship_tb (
    relationship_id VARCHAR(10) PRIMARY KEY,
    relationship VARCHAR(50) NOT NULL
);

-- (ဃ) မြို့ဇယား

CREATE TABLE city_tb (
    city_id VARCHAR(10) PRIMARY KEY,
    city_name VARCHAR(50) NOT NULL
);

-- =======================================================
-- ၃။ SUB-MASTER TABLES များ
-- =======================================================

-- (င) ရပ်ကွက်/လိပ်စာဇယား

CREATE TABLE address_tb (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    ward VARCHAR(50) NOT NULL,
    city_id VARCHAR(10),
    FOREIGN KEY (city_id) REFERENCES city_tb(city_id)
) AUTO_INCREMENT = 1;

-- (စ) မှတ်ပုံတင်အသေးစိတ်ဇယား (serial_number ကို VARCHAR သို့ ပြောင်းလဲထားပါသည်)

CREATE TABLE nrc_tb (
    nrc_id INT AUTO_INCREMENT PRIMARY KEY,
    state_region_id VARCHAR(10),
    township_code VARCHAR(10) NOT NULL,
    nrc_type_id VARCHAR(10),
    serial_number VARCHAR(10) NOT NULL, 
    FOREIGN KEY (state_region_id) REFERENCES state_region_tb(state_region_id),
    FOREIGN KEY (nrc_type_id) REFERENCES nrc_type_tb(nrc_type_id)
) AUTO_INCREMENT = 1;

-- =======================================================
-- ၄။ MAIN TABLE (လူပုဂ္ဂိုလ်ဇယား)
-- =======================================================

CREATE TABLE personal_tb (
    personal_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    nrc_id INT,
    father_name VARCHAR(50) NOT NULL,
    relationship_id VARCHAR(10),
    address_id INT,
    FOREIGN KEY (nrc_id) REFERENCES nrc_tb(nrc_id),
    FOREIGN KEY (relationship_id) REFERENCES relationship_tb(relationship_id),
    FOREIGN KEY (address_id) REFERENCES address_tb(address_id)
) AUTO_INCREMENT = 1;


-- (က) ရန်ကုန်တိုင်းဒေသကြီး ထည့်ခြင်း

INSERT INTO state_region_tb (state_region_id, state_region) 
VALUES ('12', 'YANGON');

-- (ခ) မှတ်ပုံတင်အမျိုးအစား (နိုင်) ထည့်ခြင်း

INSERT INTO nrc_type_tb (nrc_type_id, nrc_type) 
VALUES ('N', 'Naing');

-- (ဂ) ပတ်သက်မှုပုံစံ ထည့်ခြင်း

INSERT INTO relationship_tb (relationship_id, relationship) VALUES 
('R01', 'Friend'),
('R02', 'College');

-- (ဃ) ရန်ကုန်မြို့တွင်း မြို့နယ်များ (အင်္ဂလိပ်လို)

INSERT INTO city_tb (city_id, city_name) VALUES 
('YGN01', 'Kamaryut'),
('YGN02', 'Hlaing'),
('YGN03', 'Bahan'),
('YGN04', 'Sanchaung'),
('YGN05', 'Kyauktada');

-- (င) ရပ်ကွက်/လိပ်စာဇယား
-- Friend ၅ ယောက်အတွက် လိပ်စာ

INSERT INTO address_tb (ward, city_id) VALUES 
('Ward 1', 'YGN01'),
('Ward 2', 'YGN02'),
('Ward 3', 'YGN03'),
('Ward 4', 'YGN04'),
('Ward 5', 'YGN05');

-- College ၅ ယောက်အတွက် လိပ်စာ

INSERT INTO address_tb (ward, city_id) VALUES 
('Ward 6', 'YGN01'),
('Ward 7', 'YGN02'),
('Ward 8', 'YGN03'),
('Ward 9', 'YGN04'),
('Ward 10', 'YGN05');


-- (စ) မှတ်ပုံတင်အသေးစိတ်ဇယား
-- Friend ၅ ယောက်အတွက် NRC (၁၂/KAMAYA(N)111111 ပုံစံမျိုး ထွက်လာပါမယ်)

INSERT INTO nrc_tb (state_region_id, township_code, nrc_type_id, serial_number) VALUES 
('12', 'KAMAYA', 'N', '111111'),
('12', 'LATHANA', 'N', '222222'),
('12', 'BAHANA', 'N', '333333'),
('12', 'SANCHA', 'N', '444444'),
('12', 'KATATA', 'N', '555555');

-- College ၅ ယောက်အတွက် NRC

INSERT INTO nrc_tb (state_region_id, township_code, nrc_type_id, serial_number) VALUES 
('12', 'KAMAYA', 'N', '666666'),
('12', 'LATHANA', 'N', '777777'),
('12', 'BAHANA', 'N', '888888'),
('12', 'SANCHA', 'N', '999999'),
('12', 'KATATA', 'N', '012345');

-- Friend (သူငယ်ချင်း ၅ ယောက်)

INSERT INTO personal_tb (first_name, last_name, nrc_id, father_name, relationship_id, address_id) VALUES 
('Tun', 'Tun', 1, 'U Mya', 'R01', 1),
('Bo', 'Bo', 2, 'U Hla', 'R01', 2),
('Zaw', 'Zaw', 3, 'U Aung', 'R01', 3),
('Mi', 'Ni', 4, 'U Ba', 'R01', 4),
('Kyaw', 'Kyaw', 5, 'U Sein', 'R01', 5);

-- College (လုပ်ဖော်ကိုင်ဖက် ၅ ယောက်)

INSERT INTO personal_tb (first_name, last_name, nrc_id, father_name, relationship_id, address_id) VALUES 
('Thida', 'Tun', 6, 'U Kyaw', 'R02', 6),
('Maung', 'Maung', 7, 'U Tin', 'R02', 7),
('Su', 'Su', 8, 'U Myat', 'R02', 8),
('Wai', 'Linn', 9, 'U Tun', 'R02', 9),
('Thandar', 'Tun', 10, 'U Han', 'R02', 10);

-- ပြန်လည်စစ်ဆေးရန် Select Query

SELECT p.personal_id, 
       CONCAT(p.first_name, ' ', p.last_name) AS full_name,
       CONCAT(n.state_region_id, '/', n.township_code, '(', n.nrc_type_id, ')', n.serial_number) AS nrc_no,
       p.father_name,
       r.relationship, 
       CONCAT(a.ward, ', ', c.city_name, ' Township') AS full_address
FROM personal_tb p
JOIN nrc_tb n ON p.nrc_id = n.nrc_id
JOIN relationship_tb r ON p.relationship_id = r.relationship_id
JOIN address_tb a ON p.address_id = a.address_id
JOIN city_tb c ON a.city_id = c.city_id;

