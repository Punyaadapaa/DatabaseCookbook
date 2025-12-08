USE cookbook_db
GO

-- SP Delete Tabel kategori
CREATE PROCEDURE sp_delete_kategori
    @id_kategori INT
AS
BEGIN
    DELETE FROM kategori
    WHERE id_kategori = @id_kategori;
END;
GO

-- SP Delete Tabel tingkat_kesulitan
CREATE PROCEDURE sp_delete_tingkat_kesulitan
    @id_tingkat INT
AS
BEGIN
    DELETE FROM tingkat_kesulitan
    WHERE id_tingkat = @id_tingkat;
END;
GO

-- SP Delete Tabel bahan
CREATE PROCEDURE sp_delete_bahan
    @id_bahan INT
AS
BEGIN
    DELETE FROM bahan
    WHERE id_bahan = @id_bahan;
END;
GO

-- SP Delete Tabel resep
CREATE PROCEDURE sp_delete_resep
    @id_resep INT
AS
BEGIN
    DELETE FROM resep
    WHERE id_resep = @id_resep;
END;
GO

-- SP Delete Tabel langkah_memasak
CREATE PROCEDURE sp_delete_langkah_memasak
    @id_langkah INT
AS
BEGIN
    DELETE FROM langkah_memasak
    WHERE id_langkah = @id_langkah;
END;
GO

-- SP Delete Tabel resep_bahan
CREATE PROCEDURE sp_delete_resep_bahan
    @id_resep INT,
    @id_bahan INT
AS
BEGIN
    DELETE FROM resep_bahan
    WHERE id_resep = @id_resep
      AND id_bahan = @id_bahan;
END;
GO