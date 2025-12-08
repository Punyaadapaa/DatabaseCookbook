USE cookbook_db
GO

-- SP Insert Tabel kategori
CREATE PROCEDURE sp_insert_kategori
    @nama_kategori VARCHAR(100),
    @deskripsi TEXT = NULL
AS
BEGIN
    INSERT INTO kategori (nama_kategori, deskripsi)
    VALUES (@nama_kategori, @deskripsi);
END;
GO

-- SP Insert Tabel tingkat_kesulitan
CREATE PROCEDURE sp_insert_tingkat_kesulitan
    @nama_tingkat VARCHAR(50),
    @deskripsi TEXT = NULL
AS
BEGIN
    INSERT INTO tingkat_kesulitan (nama_tingkat, deskripsi)
    VALUES (@nama_tingkat, @deskripsi);
END;
GO

-- SP Insert Tabel bahan
CREATE PROCEDURE sp_insert_bahan
    @nama_bahan VARCHAR(100),
    @satuan VARCHAR(50),
    @deskripsi TEXT = NULL
AS
BEGIN
    INSERT INTO bahan (nama_bahan, satuan, deskripsi)
    VALUES (@nama_bahan, @satuan, @deskripsi);
END;
GO

-- SP Insert Tabel resep
CREATE PROCEDURE sp_insert_resep
    @nama_resep VARCHAR(200),
    @id_kategori INT,
    @id_tingkat INT,
    @waktu_penyiapan INT,
    @waktu_memasak INT,
    @porsi INT
AS
BEGIN
    INSERT INTO resep (
        nama_resep,
        id_kategori,
        id_tingkat,
        waktu_penyiapan,
        waktu_memasak,
        porsi
    )
    VALUES (
        @nama_resep,
        @id_kategori,
        @id_tingkat,
        @waktu_penyiapan,
        @waktu_memasak,
        @porsi
    );
END;
GO

-- SP Insert Tabel langkah_memasak
CREATE PROCEDURE sp_insert_langkah_memasak
    @id_resep INT,
    @urutan INT,
    @deskripsi_langkah TEXT,
    @waktu_durasi INT = NULL
AS
BEGIN
    INSERT INTO langkah_memasak (
        id_resep,
        urutan,
        deskripsi_langkah,
        waktu_durasi
    )
    VALUES (
        @id_resep,
        @urutan,
        @deskripsi_langkah,
        @waktu_durasi
    );
END;
GO

-- SP Insert Tabel resep_bahan
CREATE PROCEDURE sp_insert_resep_bahan
    @id_resep INT,
    @id_bahan INT,
    @jumlah DECIMAL(10,2),
    @catatan VARCHAR(255) = NULL
AS
BEGIN
    INSERT INTO resep_bahan (
        id_resep,
        id_bahan,
        jumlah,
        catatan
    )
    VALUES (
        @id_resep,
        @id_bahan,
        @jumlah,
        @catatan
    );
END;
GO