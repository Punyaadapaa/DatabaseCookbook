USE cookbook_db;
GO

DELETE FROM resep_bahan;
DELETE FROM langkah_memasak;
DELETE FROM resep;
DELETE FROM bahan;
DELETE FROM tingkat_kesulitan;
DELETE FROM kategori;
GO

DBCC CHECKIDENT ('kategori', RESEED, 0);
DBCC CHECKIDENT ('tingkat_kesulitan', RESEED, 0);
DBCC CHECKIDENT ('bahan', RESEED, 0);
DBCC CHECKIDENT ('resep', RESEED, 0);
DBCC CHECKIDENT ('langkah_memasak', RESEED, 0);
GO

-- Insert data kategori 
INSERT INTO kategori (nama_kategori, deskripsi) VALUES
('Makanan Utama', 'Hidangan utama sebagai sajian utama sehari-hari'), 
('Cemilan', 'Makanan ringan di antara waktu makan'),                
('Dessert', 'Hidangan penutup yang manis'),                        
('Minuman', 'Berbagai jenis minuman segar');                      

-- Insert data tingkat_kesulitan 
INSERT INTO tingkat_kesulitan (nama_tingkat, deskripsi) VALUES
('Mudah', 'Cocok untuk pemula, langkah sederhana'),                 
('Sedang', 'Memerlukan sedikit pengalaman memasak'),                
('Sulit', 'Memerlukan keahlian khusus dan waktu lebih lama');      

-- Insert data bahan 
INSERT INTO bahan (nama_bahan, satuan, deskripsi) VALUES
-- Bahan Umum
('Tepung Terigu', 'gram', 'Tepung serbaguna untuk berbagai masakan'),
('Gula Pasir', 'gram', 'Pemanis dasar'),
('Telur Ayam', 'butir', 'Bahan protein serbaguna'),
('Susu Cair', 'ml', 'Untuk masakan dan minuman'),
('Minyak Goreng', 'ml', 'Untuk menggoreng dan menumis'),
('Garam', 'sdt', 'Bumbu dasar'),
-- Bahan Makanan Utama 
('Nasi', 'porsi', 'Makanan pokok'),
('Daging Ayam', 'gram', 'Protein hewani'),
('Bawang Merah', 'siung', 'Bumbu aromatik'),
('Bawang Putih', 'siung', 'Bumbu dasar'),
('Kecap Manis', 'sdm', 'Bumbu khas Indonesia'),
('Mie Telur', 'gram', 'Mie untuk berbagai masakan'),
-- Bahan Cemilan 
('Kentang', 'buah', 'Umbi untuk cemilan'),
('Keju Mozzarella', 'gram', 'Keju leleh untuk cemilan'),
('Tepung Roti', 'gram', 'Pelapis gorengan'),
-- Bahan Dessert 
('Coklat Bubuk', 'gram', 'Untuk kue dan dessert'),
('Mentega', 'gram', 'Lemak untuk kue'),
('Pisang', 'buah', 'Buah untuk dessert'),
('Madu', 'sdm', 'Pemanis alami'),
-- Bahan Minuman 
('Kopi Bubuk', 'sdt', 'Bahan dasar kopi'),
('Teh Celup', 'kantong', 'Teh untuk diseduh'),
('Jahe', 'ruas', 'Untuk minuman hangat'),
('Jeruk Nipis', 'buah', 'Untuk minuman segar'),
('Es Batu', 'kotak', 'Untuk minuman dingin'),
('Gula Aren', 'sdm', 'Pemanis tradisional');

-- Insert data resep
INSERT INTO resep (nama_resep, id_kategori, id_tingkat, waktu_penyiapan, waktu_memasak, porsi) VALUES
('Nasi Goreng Ayam', 1, 1, 15, 10, 2),   
('Mie Goreng Spesial', 1, 2, 20, 15, 3),  
('Kentang Goreng Keju', 2, 1, 10, 15, 2), 
('Stick Mozzarella', 2, 2, 15, 5, 4),     
('Puding Coklat', 3, 1, 10, 0, 6),       
('Pisang Caramel', 3, 2, 15, 10, 2),      
('Kopi Susu Gula Aren', 4, 1, 5, 0, 1),   
('Teh Jahe Hangat', 4, 1, 10, 10, 2);    

-- Insert data langkah_memasak
INSERT INTO langkah_memasak (id_resep, urutan, deskripsi_langkah, waktu_durasi) VALUES
-- Resep 1: Nasi Goreng Ayam
(1, 1, 'Panaskan minyak dalam wajan', 2),
(1, 2, 'Tumis bawang merah dan bawang putih cincang hingga harum', 3),
(1, 3, 'Masukkan ayam yang sudah dipotong dadu, masak hingga matang', 5),
(1, 4, 'Tambahkan nasi, kecap, dan garam, aduk rata hingga panas', 5),
-- Resep 2: Mie Goreng Spesial
(2, 1, 'Rebus mie telur hingga setengah matang, tiriskan', 5),
(2, 2, 'Panaskan minyak, tumis bawang putih cincang', 3),
(2, 3, 'Masukkan sayuran dan bahan pelengkap lainnya', 4),
(2, 4, 'Tambahkan mie dan bumbu, aduk hingga matang', 5),
-- Resep 3: Kentang Goreng Keju
(3, 1, 'Kupas kentang dan potong bentuk stik', 5),
(3, 2, 'Rendam kentang dalam air garam 10 menit, tiriskan', 10),
(3, 3, 'Goreng kentang hingga kuning keemasan', 10),
(3, 4, 'Taburi dengan keju parut dan sajikan', 1),
-- Resep 4: Stick Mozzarella
(4, 1, 'Potong keju mozzarella bentuk stik', 5),
(4, 2, 'Gulung keju dalam tepung terigu, celup telur, lalu tepung roti', 5),
(4, 3, 'Goreng dalam minyak panas hingga kuning keemasan', 4),
(4, 4, 'Angkat dan tiriskan di atas kertas minyak', 1),
-- Resep 5: Puding Coklat
(5, 1, 'Campur semua bahan puding dalam panci', 3),
(5, 2, 'Panaskan dengan api kecil sambil diaduk terus hingga mendidih', 7),
(5, 3, 'Tuang ke dalam cetakan, biarkan dingin', 1),
(5, 4, 'Masukkan kulkas minimal 2 jam sebelum disajikan', 120),
-- Resep 6: Pisang Caramel
(6, 1, 'Kupas pisang dan belah memanjang', 3),
(6, 2, 'Panaskan mentega dalam wajan', 2),
(6, 3, 'Masukkan pisang, panggang hingga kecoklatan', 5),
(6, 4, 'Tuang madu di atasnya, sajikan hangat', 1),
-- Resep 7: Kopi Susu Gula Aren
(7, 1, 'Seduh kopi dengan air panas', 3),
(7, 2, 'Tambahkan gula aren, aduk hingga larut', 1),
(7, 3, 'Tuang susu dan es batu', 1),
-- Resep 8: Teh Jahe Hangat
(8, 1, 'Rebus air dengan jahe yang sudah dimemarkan', 8),
(8, 2, 'Masukkan teh celup, biarkan 2 menit', 2),
(8, 3, 'Tambahkan gula sesuai selera, aduk rata', 1);

-- Insert data resep_bahan
INSERT INTO resep_bahan (id_resep, id_bahan, jumlah, catatan) VALUES
-- Resep 1: Nasi Goreng Ayam
(1, 7, 2, 'Nasi dingin lebih baik'),
(1, 8, 200, 'Potong dadu kecil'),
(1, 9, 4, 'Cincang halus'),
(1, 10, 3, 'Cincang halus'),
(1, 5, 30, 'Untuk menumis'),
(1, 11, 2, 'Sesuai selera'),
(1, 6, 0.5, 'Secukupnya'),

-- Resep 2: Mie Goreng Spesial
(2, 12, 250, 'Rebus setengah matang'),
(2, 10, 4, 'Cincang halus'),
(2, 5, 40, 'Untuk menumis'),
(2, 11, 3, 'Sesuai selera'),
(2, 6, 0.5, 'Secukupnya'),

-- Resep 3: Kentang Goreng Keju
(3, 13, 4, 'Ukuran sedang'),
(3, 14, 100, 'Parut kasar'),
(3, 5, 500, 'Untuk menggoreng deep fry'),
(3, 6, 1, 'Untuk merendam'),

-- Resep 4: Stick Mozzarella
(4, 14, 200, 'Potong stik 1x5 cm'),
(4, 1, 100, 'Untuk pelapis'),
(4, 3, 2, 'Kocok lepas'),
(4, 15, 150, 'Tepung roti kasar'),
(4, 5, 300, 'Untuk menggoreng'),

-- Resep 5: Puding Coklat
(5, 16, 50, 'Kualitas baik'),
(5, 2, 100, 'Bisa dikurangi jika kurang suka manis'),
(5, 4, 500, 'Susu full cream'),

-- Resep 6: Pisang Caramel 
(6, 18, 3, 'Pisang kepok atau raja'),      
(6, 19, 2, 'Sesuai selera'),               
(6, 17, 30, 'Lelehkan terlebih dahulu'),    

-- Resep 7: Kopi Susu Gula Aren 
(7, 20, 2, 'Kopi bubuk pilihan'),           
(7, 25, 15, 'Gula aren disisir'),           
(7, 4, 150, 'Susu cair'),                   
(7, 24, 5, 'Es batu kotak'),                

-- Resep 8: Teh Jahe Hangat
(8, 21, 2, 'Teh celup berkualitas'),
(8, 22, 3, 'Memarkan terlebih dahulu'),
(8, 2, 20, 'Bisa diganti madu');

-- Verifikasi data
SELECT 'Kategori' as Tabel, COUNT(*) as Jumlah FROM kategori
UNION ALL
SELECT 'Tingkat Kesulitan', COUNT(*) FROM tingkat_kesulitan
UNION ALL
SELECT 'Bahan', COUNT(*) FROM bahan
UNION ALL
SELECT 'Resep', COUNT(*) FROM resep
UNION ALL
SELECT 'Langkah Memasak', COUNT(*) FROM langkah_memasak
UNION ALL
SELECT 'Resep_Bahan', COUNT(*) FROM resep_bahan;
GO