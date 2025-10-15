-- PEMBUKTIAN USER DATA_ENGINEER BISA CRUD, CREATE, ALTER DAN MODIFY

-- PEMBUKTIAN CRUD --> BERHASIL
-- Menambahkan Data
INSERT INTO SALAM.Mahasiswa(nim, nama_lengkap, email, alamat, tanggal_lahir, jenis_kelamin, jurusan, fakultas, angkatan, semester, ipk, status_mahasiswa)
VALUES
('1237050111', 'Putri Puspita', 'putri@gmail.com', 'Bandung', '2004-03-24', 'P', 'Teknik Informatika', 'Sains dan Teknologi', 2023, 5, 4, 'Aktif');

-- Membaca atau Menampilkan Data
SELECT nim, nama_lengkap, jurusan, fakultas, angkatan, semester, status_mahasiswa FROM SALAM.mahasiswa;

-- Mengupdate Data
UPDATE SALAM.Mahasiswa SET nama_lengkap = 'Siti Puspa Padilah' WHERE nim = '1237050111';

-- Menghapus Data
DELETE FROM SALAM.Mahasiswa WHERE nim = '1237050567';
SELECT * FROM SALAM.Mahasiswa;

-- PEMBUKTIAN CREATE TABLE BARU, ALTER, DAN DROP --> BERHASIL
CREATE TABLE SALAM.Penjualan(
	id_barang VARCHAR(20) PRIMARY KEY UNIQUE NOT NULL,
	nama_barang VARCHAR(50) NOT NULL,
	harga_barang INTEGER NOT NULL,
	jumlah INTEGER NOT NULL
);

SELECT * FROM SALAM.Penjualan;

ALTER TABLE SALAM.Penjualan ADD COLUMN pembayaran VARCHAR(20) NOT NULL CHECK (pembayaran IN ('Cash','Transfer'));

DROP TABLE SALAM.Penjualan;


