-- PEMBUKTIAN READ ONLY PADA USER BI_DEV

-- Menampilkan Data (READ) --> BERHASIL
SELECT * FROM SALAM.Mahasiswa;

-- Meupdate data (UPDATE) --> GAGAL
UPDATE SALAM.Mahasiswa SET angkatan = 2026 WHERE nama_lengkap = 'Pauzan Mubarok';