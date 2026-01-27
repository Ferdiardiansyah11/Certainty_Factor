-- Setup Database untuk Sistem Pakar Diagnosa Penyakit Cabai
-- Jalankan script ini di MySQL untuk membuat database

-- Buat database
CREATE DATABASE IF NOT EXISTS certainty_factor 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Gunakan database
USE certainty_factor;

-- Buat table penyakit
CREATE TABLE IF NOT EXISTS penyakit (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Buat table gejala
CREATE TABLE IF NOT EXISTS gejala (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Buat table relasi penyakit-gejala
CREATE TABLE IF NOT EXISTS penyakit_gejala (
    id INT AUTO_INCREMENT PRIMARY KEY,
    penyakit_id INT NOT NULL,
    gejala_id INT NOT NULL,
    cf_pakar DECIMAL(3,2) NOT NULL,
    FOREIGN KEY (penyakit_id) REFERENCES penyakit(id) ON DELETE CASCADE,
    FOREIGN KEY (gejala_id) REFERENCES gejala(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert data penyakit
INSERT INTO penyakit (nama) VALUES 
('Layu Fusarium'),
('Busuk Akar'),
('Antraknosa'),
('Bercak Daun Cercospora'),
('Virus Kuning Keriting'),
('Layu Bakteri'),
('Busuk Buah Phytophthora'),
('Embun Tepung'),
('Serangan Lalat Buah'),
('Serangan Thrips')
ON DUPLICATE KEY UPDATE nama=nama;

-- Insert data gejala
INSERT INTO gejala (nama) VALUES 
('Daun menguning'),
('Batang layu'),
('Akar membusuk'),
('Bercak hitam pada buah'),
('Bercak coklat pada daun'),
('Daun mengkerut dan keriting'),
('Pertumbuhan tanaman terhambat'),
('Batang menghitam'),
('Buah membusuk'),
('Daun rontok'),
('Bercak putih seperti tepung pada daun'),
('Buah berlubang'),
('Daun berbintik perak'),
('Bunga rontok'),
('Akar berwarna coklat kehitaman'),
('Batang kering dan patah'),
('Buah keriput'),
('Daun menebal'),
('Tanaman kerdil'),
('Pembuluh batang berwarna coklat')
ON DUPLICATE KEY UPDATE nama=nama;

-- Insert relasi penyakit-gejala dengan CF pakar

-- Layu Fusarium
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.8 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Fusarium' AND g.nama = 'Daun menguning'
ON DUPLICATE KEY UPDATE cf_pakar=0.8;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.9 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Fusarium' AND g.nama = 'Batang layu'
ON DUPLICATE KEY UPDATE cf_pakar=0.9;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Fusarium' AND g.nama = 'Pembuluh batang berwarna coklat'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Fusarium' AND g.nama = 'Daun rontok'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.6 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Fusarium' AND g.nama = 'Pertumbuhan tanaman terhambat'
ON DUPLICATE KEY UPDATE cf_pakar=0.6;

-- Busuk Akar
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Akar' AND g.nama = 'Batang layu'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Akar' AND g.nama = 'Akar membusuk'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.9 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Akar' AND g.nama = 'Akar berwarna coklat kehitaman'
ON DUPLICATE KEY UPDATE cf_pakar=0.9;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.6 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Akar' AND g.nama = 'Daun menguning'
ON DUPLICATE KEY UPDATE cf_pakar=0.6;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Akar' AND g.nama = 'Pertumbuhan tanaman terhambat'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

-- Antraknosa
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Antraknosa' AND g.nama = 'Bercak hitam pada buah'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.85 FROM penyakit p, gejala g 
WHERE p.nama = 'Antraknosa' AND g.nama = 'Buah membusuk'
ON DUPLICATE KEY UPDATE cf_pakar=0.85;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Antraknosa' AND g.nama = 'Bercak coklat pada daun'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.8 FROM penyakit p, gejala g 
WHERE p.nama = 'Antraknosa' AND g.nama = 'Buah keriput'
ON DUPLICATE KEY UPDATE cf_pakar=0.8;

-- Bercak Daun Cercospora
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Bercak Daun Cercospora' AND g.nama = 'Bercak coklat pada daun'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Bercak Daun Cercospora' AND g.nama = 'Daun menguning'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.85 FROM penyakit p, gejala g 
WHERE p.nama = 'Bercak Daun Cercospora' AND g.nama = 'Daun rontok'
ON DUPLICATE KEY UPDATE cf_pakar=0.85;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.6 FROM penyakit p, gejala g 
WHERE p.nama = 'Bercak Daun Cercospora' AND g.nama = 'Pertumbuhan tanaman terhambat'
ON DUPLICATE KEY UPDATE cf_pakar=0.6;

-- Virus Kuning Keriting
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Virus Kuning Keriting' AND g.nama = 'Daun mengkerut dan keriting'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.9 FROM penyakit p, gejala g 
WHERE p.nama = 'Virus Kuning Keriting' AND g.nama = 'Daun menguning'
ON DUPLICATE KEY UPDATE cf_pakar=0.9;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.85 FROM penyakit p, gejala g 
WHERE p.nama = 'Virus Kuning Keriting' AND g.nama = 'Pertumbuhan tanaman terhambat'
ON DUPLICATE KEY UPDATE cf_pakar=0.85;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.8 FROM penyakit p, gejala g 
WHERE p.nama = 'Virus Kuning Keriting' AND g.nama = 'Tanaman kerdil'
ON DUPLICATE KEY UPDATE cf_pakar=0.8;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.75 FROM penyakit p, gejala g 
WHERE p.nama = 'Virus Kuning Keriting' AND g.nama = 'Daun menebal'
ON DUPLICATE KEY UPDATE cf_pakar=0.75;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Virus Kuning Keriting' AND g.nama = 'Bunga rontok'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

-- Layu Bakteri
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.9 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Bakteri' AND g.nama = 'Batang layu'
ON DUPLICATE KEY UPDATE cf_pakar=0.9;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.8 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Bakteri' AND g.nama = 'Daun menguning'
ON DUPLICATE KEY UPDATE cf_pakar=0.8;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.85 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Bakteri' AND g.nama = 'Batang menghitam'
ON DUPLICATE KEY UPDATE cf_pakar=0.85;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.9 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Bakteri' AND g.nama = 'Pembuluh batang berwarna coklat'
ON DUPLICATE KEY UPDATE cf_pakar=0.9;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.75 FROM penyakit p, gejala g 
WHERE p.nama = 'Layu Bakteri' AND g.nama = 'Batang kering dan patah'
ON DUPLICATE KEY UPDATE cf_pakar=0.75;

-- Busuk Buah Phytophthora
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Buah Phytophthora' AND g.nama = 'Buah membusuk'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.85 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Buah Phytophthora' AND g.nama = 'Bercak hitam pada buah'
ON DUPLICATE KEY UPDATE cf_pakar=0.85;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Buah Phytophthora' AND g.nama = 'Batang menghitam'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.8 FROM penyakit p, gejala g 
WHERE p.nama = 'Busuk Buah Phytophthora' AND g.nama = 'Buah keriput'
ON DUPLICATE KEY UPDATE cf_pakar=0.8;

-- Embun Tepung
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Embun Tepung' AND g.nama = 'Bercak putih seperti tepung pada daun'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Embun Tepung' AND g.nama = 'Daun menguning'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.65 FROM penyakit p, gejala g 
WHERE p.nama = 'Embun Tepung' AND g.nama = 'Pertumbuhan tanaman terhambat'
ON DUPLICATE KEY UPDATE cf_pakar=0.65;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.6 FROM penyakit p, gejala g 
WHERE p.nama = 'Embun Tepung' AND g.nama = 'Daun rontok'
ON DUPLICATE KEY UPDATE cf_pakar=0.6;

-- Serangan Lalat Buah
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.95 FROM penyakit p, gejala g 
WHERE p.nama = 'Serangan Lalat Buah' AND g.nama = 'Buah berlubang'
ON DUPLICATE KEY UPDATE cf_pakar=0.95;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.85 FROM penyakit p, gejala g 
WHERE p.nama = 'Serangan Lalat Buah' AND g.nama = 'Buah membusuk'
ON DUPLICATE KEY UPDATE cf_pakar=0.85;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.75 FROM penyakit p, gejala g 
WHERE p.nama = 'Serangan Lalat Buah' AND g.nama = 'Buah keriput'
ON DUPLICATE KEY UPDATE cf_pakar=0.75;

-- Serangan Thrips
INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.9 FROM penyakit p, gejala g 
WHERE p.nama = 'Serangan Thrips' AND g.nama = 'Daun berbintik perak'
ON DUPLICATE KEY UPDATE cf_pakar=0.9;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.85 FROM penyakit p, gejala g 
WHERE p.nama = 'Serangan Thrips' AND g.nama = 'Daun mengkerut dan keriting'
ON DUPLICATE KEY UPDATE cf_pakar=0.85;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.7 FROM penyakit p, gejala g 
WHERE p.nama = 'Serangan Thrips' AND g.nama = 'Pertumbuhan tanaman terhambat'
ON DUPLICATE KEY UPDATE cf_pakar=0.7;

INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) 
SELECT p.id, g.id, 0.75 FROM penyakit p, gejala g 
WHERE p.nama = 'Serangan Thrips' AND g.nama = 'Bunga rontok'
ON DUPLICATE KEY UPDATE cf_pakar=0.75;

-- Tampilkan data
SELECT 'Data Penyakit:' as '';
SELECT * FROM penyakit;

SELECT 'Data Gejala:' as '';
SELECT * FROM gejala;

SELECT 'Relasi Penyakit-Gejala:' as '';
SELECT 
    p.nama as penyakit,
    g.nama as gejala,
    pg.cf_pakar
FROM penyakit_gejala pg
JOIN penyakit p ON pg.penyakit_id = p.id
JOIN gejala g ON pg.gejala_id = g.id
ORDER BY p.nama, g.nama;
