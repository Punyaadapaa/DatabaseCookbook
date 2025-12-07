--database, scema
IF DB_ID ('cookbook_db') IS NULL
	CREATE DATABASE cookbook_db;
GO

USE cookbook_db;
GO

-- kategori 
CREATE TABLE kategori (
    id_kategori INT PRIMARY KEY IDENTITY(1,1),
    nama_kategori VARCHAR(100) NOT NULL,
    deskripsi TEXT
);

-- tingkat_kesulitan
CREATE TABLE tingkat_kesulitan (
    id_tingkat INT PRIMARY KEY IDENTITY(1,1),
    nama_tingkat VARCHAR(50) NOT NULL UNIQUE,
    deskripsi TEXT
);

-- bahan 
CREATE TABLE bahan (
    id_bahan INT PRIMARY KEY IDENTITY(1,1),
    nama_bahan VARCHAR(100) NOT NULL,
    satuan VARCHAR(50) NOT NULL,
    deskripsi TEXT
);

-- resep
CREATE TABLE resep (
    id_resep INT PRIMARY KEY IDENTITY(1,1),
    nama_resep VARCHAR(200) NOT NULL,
    id_kategori INT,
    id_tingkat INT,
    waktu_penyiapan INT,
    waktu_memasak INT,
    porsi INT,
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori),
    FOREIGN KEY (id_tingkat) REFERENCES tingkat_kesulitan(id_tingkat)
);

-- langkah_memasak 
CREATE TABLE langkah_memasak (
    id_langkah INT PRIMARY KEY IDENTITY(1,1),
    id_resep INT,
    urutan INT NOT NULL,
    deskripsi_langkah TEXT NOT NULL,
    waktu_durasi INT, -- dalam menit
    FOREIGN KEY (id_resep) REFERENCES resep(id_resep) ON DELETE CASCADE
);

-- resep_bahan 
CREATE TABLE resep_bahan (
    id_resep INT,
    id_bahan INT,
    jumlah DECIMAL(10,2),
    catatan VARCHAR(255),
    PRIMARY KEY (id_resep, id_bahan),
    FOREIGN KEY (id_resep) REFERENCES resep(id_resep) ON DELETE CASCADE,
    FOREIGN KEY (id_bahan) REFERENCES bahan(id_bahan) ON DELETE CASCADE
);