-- Membuat schema 
CREATE SCHEMA SALAM;

-- Membuat Tabel Mahasiswa
CREATE TABLE SALAM.Mahasiswa (
    nim CHAR(10) PRIMARY KEY UNIQUE NOT NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    alamat VARCHAR(255) NOT NULL,
    tanggal_lahir DATE NOT NULL,
    jenis_kelamin CHAR(1) NOT NULL CHECK (jenis_kelamin IN ('L', 'P')) ,
    jurusan VARCHAR(50) NOT NULL,
    fakultas VARCHAR(50) NOT NULL,
    angkatan INTEGER NOT NULL,
    semester INTEGER NOT NULL CHECK (semester BETWEEN 1 AND 8),
    ipk DECIMAL(3,2) NOT NULL CHECK (ipk BETWEEN 0.00 AND 4.00),
    status_mahasiswa VARCHAR(20) NOT NULL,

    -- Cek Constraint Status Mahasiswa
    CONSTRAINT cek_status CHECK (status_mahasiswa IN ('Aktif', 'Cuti', 'Lulus'))
);

-- Menambahkan Data Ke Tabel Mahasiswa
INSERT INTO SALAM.Mahasiswa (nim, nama_lengkap, email, alamat, tanggal_lahir, jenis_kelamin, jurusan, fakultas, angkatan, semester, ipk, status_mahasiswa) 
VALUES
('1237050111', 'Putri Puspita', 'putri28@gmail.com', 'Bandung', '2004-07-27', 'P', 'Teknik Informatika', 'Fakultas Sains dan Teknologi', 2023, 5, 4.00, 'Aktif');

-- Menampilkan Data Dari Tabel Mahasiswa
SELECT * FROM SALAM.Mahasiswa;

-- Menambahkan data semester salah ke tabel mahasiswa -->GAGAL
INSERT INTO SALAM.Mahasiswa (nim, nama_lengkap, email, alamat, tanggal_lahir, jenis_kelamin, jurusan, fakultas, angkatan, semester, ipk, status_mahasiswa) 
VALUES
('1237050123', 'Siti Puspa Padilah', 'puspa22@gmail.com', 'Sukabumi', '2001-09-12', 'P', 'Fisika', 'Sains dan Teknologi', 2019, 10, 2.5, 'Cuti');