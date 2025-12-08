USE cookbook_db
GO

-- SP Update Tabel kategori
CREATE PROCEDURE sp_update_kategori
    @id_kategori   INT,
    @nama_kategori VARCHAR(100),
    @deskripsi     TEXT = NULL
AS
BEGIN
    UPDATE kategori
    SET nama_kategori = @nama_kategori,
        deskripsi     = @deskripsi
    WHERE id_kategori = @id_kategori;
END;
GO

-- SP Update Tabel tingkat_kesulitan
CREATE PROCEDURE sp_update_tingkat_kesulitan
    @id_tingkat  INT,
    @nama_tingkat VARCHAR(50),
    @deskripsi    TEXT = NULL
AS
BEGIN
    UPDATE tingkat_kesulitan
    SET nama_tingkat = @nama_tingkat,
        deskripsi    = @deskripsi
    WHERE id_tingkat = @id_tingkat;
END;
GO

-- SP Update Tabel bahan
CREATE PROCEDURE sp_update_bahan
    @id_bahan   INT,
    @nama_bahan VARCHAR(100),
    @satuan     VARCHAR(50),
    @deskripsi  TEXT = NULL
AS
BEGIN
    UPDATE bahan
    SET nama_bahan = @nama_bahan,
        satuan     = @satuan,
        deskripsi  = @deskripsi
    WHERE id_bahan = @id_bahan;
END;
GO

-- SP Update Tabel resep
CREATE PROCEDURE sp_update_resep
    @id_resep        INT,
    @nama_resep      VARCHAR(200),
    @id_kategori     INT,
    @id_tingkat      INT,
    @waktu_penyiapan INT,
    @waktu_memasak   INT,
    @porsi           INT
AS
BEGIN
    UPDATE resep
    SET nama_resep      = @nama_resep,
        id_kategori     = @id_kategori,
        id_tingkat      = @id_tingkat,
        waktu_penyiapan = @waktu_penyiapan,
        waktu_memasak   = @waktu_memasak,
        porsi           = @porsi
    WHERE id_resep = @id_resep;
END;
GO

-- SP Update Tabel langkah_memasak
CREATE PROCEDURE sp_update_langkah_memasak
    @id_langkah        INT,
    @id_resep          INT,
    @urutan            INT,
    @deskripsi_langkah TEXT,
    @waktu_durasi      INT = NULL
AS
BEGIN
    UPDATE langkah_memasak
    SET id_resep          = @id_resep,
        urutan            = @urutan,
        deskripsi_langkah = @deskripsi_langkah,
        waktu_durasi      = @waktu_durasi
    WHERE id_langkah = @id_langkah;
END;
GO

-- SP Update Tabel resep_bahan
CREATE PROCEDURE sp_update_resep_bahan
    @id_resep INT,
    @id_bahan INT,
    @jumlah   DECIMAL(10,2),
    @catatan  VARCHAR(255) = NULL
AS
BEGIN
    UPDATE resep_bahan
    SET jumlah  = @jumlah,
        catatan = @catatan
    WHERE id_resep = @id_resep
      AND id_bahan = @id_bahan;
END;
GO