USE cookbook_db;
GO

-- 1. Tabel Master Kategori
SELECT 'TABEL: KATEGORI' AS [Info];
SELECT * FROM kategori;

-- 2. Tabel Master Tingkat Kesulitan
SELECT 'TABEL: TINGKAT KESULITAN' AS [Info];
SELECT * FROM tingkat_kesulitan;

-- 3. Tabel Master Bahan
SELECT 'TABEL: BAHAN' AS [Info];
SELECT * FROM bahan;

-- 4. Tabel Data Resep
SELECT 'TABEL: RESEP' AS [Info];
SELECT * FROM resep;

-- 5. Tabel Detail Langkah Memasak (Diurutkan per resep dan urutan langkah)
SELECT 'TABEL: LANGKAH MEMASAK' AS [Info];
SELECT * FROM langkah_memasak 
ORDER BY id_resep ASC, urutan ASC;

-- 6. Tabel Detail Bahan per Resep (Many-to-Many)
SELECT 'TABEL: RESEP_BAHAN (Pivot)' AS [Info];
SELECT * FROM resep_bahan 
ORDER BY id_resep ASC;
GO