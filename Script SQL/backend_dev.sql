-- PEMBUKTIAN CRUD PADA USER BACKEND_DEV --> BERHASIL

-- CREATE ATAU INSERT DATA KE TABEL MAHASISWA (CREATE)
INSERT INTO SALAM.Mahasiswa (nim, nama_lengkap, email, alamat, tanggal_lahir, jenis_kelamin, jurusan, fakultas, angkatan, semester, ipk, status_mahasiswa)
VALUES
('1237050567', 'Pauzan Mubarok', 'pauzanmubarok@gmail.com', 'Jakarta', '2007-10-20', 'L', 'Matematika', 'Sains dan Teknologi', 2025, 1, 4, 'Aktif');

-- Menampilkan Data (READ)
SELECT * FROM SALAM.Mahasiswa;

-- Mengubah Data (UPDATE)
UPDATE SALAM.Mahasiswa SET alamat = 'Bekasi' WHERE nim = '1237050111'; 

-- Menghapus Data (DELETE)
DELETE FROM SALAM.Mahasiswa WHERE nama_lengkap = 'Putri Puspita';

-- Membuat Tabel Baru --> GAGAL
CREATE TABLE SALAM.Penjualan(
	id_barang VARCHAR(20) PRIMARY KEY UNIQUE NOT NULL,
	nama_barang VARCHAR(50) NOT NULL,
	harga_barang INTEGER NOT NULL,
	jumlah INTEGER NOT NULL
);